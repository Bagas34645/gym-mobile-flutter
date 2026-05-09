// modules/registration/controllers/registration_controller.dart

import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../data/models/membership_model.dart';
import '../../../data/providers/api_service.dart';

// Step pendaftaran
enum RegistrationStep {
  pilihPaket,   // step 0
  formData,     // step 1
  faceCapture,  // step 2
  konfirmasi,   // step 3
}

class RegistrationController extends GetxController {
  // ─── STEP ─────────────────────────────────────────────────
  final currentStep = RegistrationStep.pilihPaket.obs;

  // ─── PAKET ────────────────────────────────────────────────
  final selectedPackage = Rxn<PackageModel>();

  // ─── FORM ─────────────────────────────────────────────────
  final namaController = TextEditingController();
  final noHpController = TextEditingController();
  final tanggalLahirController = TextEditingController();
  final alamatController = TextEditingController();
  final selectedGender = ''.obs;
  final formKey = GlobalKey<FormState>();

  // ─── KAMERA ───────────────────────────────────────────────
  CameraController? cameraController;
  final isCameraReady = false.obs;
  final capturedImagePath = ''.obs;
  final isFaceDetected = false.obs;

  // ─── STATE ────────────────────────────────────────────────
  final isLoading = false.obs;
  final isRegistered = false.obs;
  final registeredMemberId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initCamera();
  }

  // ─── CAMERA ───────────────────────────────────────────────
  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      // Pakai kamera depan untuk face capture
      final frontCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );
      cameraController = CameraController(
        frontCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await cameraController!.initialize();
      isCameraReady.value = true;
    } catch (e) {
      isCameraReady.value = false;
    }
  }

  // ─── NAVIGASI STEP ────────────────────────────────────────
  void goToStep(RegistrationStep step) {
    currentStep.value = step;
  }

  void nextStep() {
    switch (currentStep.value) {
      case RegistrationStep.pilihPaket:
        if (selectedPackage.value == null) {
          Get.snackbar('Perhatian', 'Pilih paket terlebih dahulu',
              snackPosition: SnackPosition.BOTTOM);
          return;
        }
        currentStep.value = RegistrationStep.formData;
        break;
      case RegistrationStep.formData:
        if (!_validateForm()) return;
        currentStep.value = RegistrationStep.faceCapture;
        break;
      case RegistrationStep.faceCapture:
        if (capturedImagePath.value.isEmpty) {
          Get.snackbar('Perhatian', 'Ambil foto wajah terlebih dahulu',
              snackPosition: SnackPosition.BOTTOM);
          return;
        }
        currentStep.value = RegistrationStep.konfirmasi;
        break;
      case RegistrationStep.konfirmasi:
        submitRegistration();
        break;
    }
  }

  void prevStep() {
    switch (currentStep.value) {
      case RegistrationStep.formData:
        currentStep.value = RegistrationStep.pilihPaket;
        break;
      case RegistrationStep.faceCapture:
        currentStep.value = RegistrationStep.formData;
        break;
      case RegistrationStep.konfirmasi:
        currentStep.value = RegistrationStep.faceCapture;
        break;
      default:
        Get.back();
    }
  }

  // ─── FORM VALIDATION ──────────────────────────────────────
  bool _validateForm() {
    if (namaController.text.trim().isEmpty) {
      Get.snackbar('Perhatian', 'Nama lengkap wajib diisi',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (noHpController.text.trim().isEmpty) {
      Get.snackbar('Perhatian', 'No. HP wajib diisi',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (tanggalLahirController.text.trim().isEmpty) {
      Get.snackbar('Perhatian', 'Tanggal lahir wajib diisi',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (alamatController.text.trim().isEmpty) {
      Get.snackbar('Perhatian', 'Alamat wajib diisi',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (selectedGender.value.isEmpty) {
      Get.snackbar('Perhatian', 'Jenis kelamin wajib dipilih',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    return true;
  }

  // ─── PILIH TANGGAL ────────────────────────────────────────
  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF6366F1),
            surface: Color(0xFF1F2937),
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      const months = [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
        'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
      ];
      tanggalLahirController.text =
          '${picked.day} ${months[picked.month]} ${picked.year}';
    }
  }

  // ─── CAPTURE FACE ─────────────────────────────────────────
  Future<void> captureFace() async {
    if (cameraController == null || !cameraController!.value.isInitialized) {
      return;
    }
    try {
      isLoading.value = true;
      final image = await cameraController!.takePicture();
      capturedImagePath.value = image.path;
      isFaceDetected.value = true;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Gagal mengambil foto. Coba lagi.',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  void retakePhoto() {
    capturedImagePath.value = '';
    isFaceDetected.value = false;
  }

  // ─── SUBMIT REGISTRATION ──────────────────────────────────
  Future<void> submitRegistration() async {
    isLoading.value = true;
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('User not logged in');

      // Convert gambar ke base64
      String? faceBase64;
      if (capturedImagePath.value.isNotEmpty) {
        final bytes = await File(capturedImagePath.value).readAsBytes();
        faceBase64 = base64Encode(bytes);
      }

      // Kirim data pendaftaran ke backend
      final result = await ApiService.registerMember({
        'google_uid': user.uid,
        'email': user.email,
        'nama_lengkap': namaController.text.trim(),
        'no_hp': noHpController.text.trim(),
        'tanggal_lahir': tanggalLahirController.text,
        'alamat': alamatController.text.trim(),
        'jenis_kelamin': selectedGender.value,
        'paket_id': selectedPackage.value!.id,
        'paket_nama': selectedPackage.value!.name,
        'paket_harga': selectedPackage.value!.price,
        'face_image': faceBase64,
        'status': 'pending_payment',
      });

      if (result != null && result['success'] == true) {
        registeredMemberId.value = result['member_id'] ?? '';

        // Kirim data wajah ke face recognition service
        if (faceBase64 != null && registeredMemberId.value.isNotEmpty) {
          await ApiService.registerFace(
            memberId: registeredMemberId.value,
            faceImageBase64: faceBase64,
          );
        }

        isLoading.value = false;
        isRegistered.value = true;

        // Navigasi ke halaman sukses
        Get.offAllNamed('/registration-success');
      } else {
        throw Exception('Pendaftaran gagal');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Gagal',
        'Terjadi kesalahan. Coba lagi.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFEF4444),
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    namaController.dispose();
    noHpController.dispose();
    tanggalLahirController.dispose();
    alamatController.dispose();
    cameraController?.dispose();
    super.onClose();
  }
}