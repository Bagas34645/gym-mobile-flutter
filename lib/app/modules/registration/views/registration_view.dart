// modules/registration/views/registration_view.dart

import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_pattern_getx/app/data/models/membership_model.dart';
import '../controllers/registration_controller.dart';
import '../../member/controllers/membership_controller.dart';
// import '../../member/models/membership_model.dart';

class RegistrationView extends GetView<RegistrationController> {
  const RegistrationView({super.key});

  static const Color _bg = Color(0xFF111827);
  static const Color _surface = Color(0xFF1F2937);
  static const Color _primary = Color(0xFF6366F1);
  static const Color _textSecondary = Color(0xFF9CA3AF);
  static const Color _textMuted = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
          onPressed: controller.prevStep,
        ),
        title: Obx(
          () => Text(
            _stepTitle(controller.currentStep.value),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildStepIndicator(),
          Expanded(
            child: Obx(() {
              switch (controller.currentStep.value) {
                case RegistrationStep.pilihPaket:
                  return _buildPilihPaket();
                case RegistrationStep.formData:
                  return _buildFormData(context);
                case RegistrationStep.faceCapture:
                  return _buildFaceCapture();
                case RegistrationStep.konfirmasi:
                  return _buildKonfirmasi();
              }
            }),
          ),
          _buildNextButton(),
        ],
      ),
    );
  }

  // ─── STEP INDICATOR ───────────────────────────────────────
  Widget _buildStepIndicator() {
    final steps = ['Paket', 'Data Diri', 'Wajah', 'Konfirmasi'];
    return Obx(() {
      final currentIndex = controller.currentStep.value.index;
      return Container(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: Row(
          children: List.generate(steps.length, (i) {
            final isDone = i < currentIndex;
            final isActive = i == currentIndex;
            return Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: isDone
                                ? const Color(0xFF4ADE80)
                                : isActive
                                ? _primary
                                : _surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isActive ? _primary : Colors.transparent,
                            ),
                          ),
                          child: Center(
                            child: isDone
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 14,
                                  )
                                : Text(
                                    '${i + 1}',
                                    style: TextStyle(
                                      color: isActive
                                          ? Colors.white
                                          : _textMuted,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          steps[i],
                          style: TextStyle(
                            color: isActive ? Colors.white : _textMuted,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (i < steps.length - 1)
                    Expanded(
                      child: Container(
                        height: 1,
                        margin: const EdgeInsets.only(bottom: 18),
                        color: isDone ? const Color(0xFF4ADE80) : _surface,
                      ),
                    ),
                ],
              ),
            );
          }),
        ),
      );
    });
  }

  // ─── STEP 1: PILIH PAKET ──────────────────────────────────
  Widget _buildPilihPaket() {
    final memCtrl = Get.find<MembershipController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () => Column(
          children: memCtrl.availablePackages
              .map((pkg) => _packageCard(pkg))
              .toList(),
        ),
      ),
    );
  }

  Widget _packageCard(PackageModel pkg) {
    return Obx(() {
      final isSelected = controller.selectedPackage.value?.id == pkg.id;
      return GestureDetector(
        onTap: () => controller.selectedPackage.value = pkg,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF1E1B4B) : _surface,
            border: Border.all(
              color: isSelected ? _primary : const Color(0xFF374151),
              width: isSelected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (pkg.isPopular)
                Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: _primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '🔥 Terpopuler',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pkg.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Akses ${pkg.duration}',
                        style: const TextStyle(color: _textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _formatPrice(pkg.price),
                        style: TextStyle(
                          color: isSelected
                              ? const Color(0xFF818CF8)
                              : Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: _primary,
                          size: 20,
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: pkg.benefits.map((b) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF312E81)
                          : const Color(0xFF374151),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      b,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFFA5B4FC)
                            : _textSecondary,
                        fontSize: 10,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ─── STEP 2: FORM DATA ────────────────────────────────────
  Widget _buildFormData(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _inputField(
            label: 'Nama Lengkap',
            controller: controller.namaController,
            icon: Icons.person_outline,
            hint: 'Masukkan nama lengkap',
          ),
          _inputField(
            label: 'No. HP',
            controller: controller.noHpController,
            icon: Icons.phone_outlined,
            hint: '08xx-xxxx-xxxx',
            keyboardType: TextInputType.phone,
          ),
          _inputField(
            label: 'Tanggal Lahir',
            controller: controller.tanggalLahirController,
            icon: Icons.calendar_today_outlined,
            hint: 'Pilih tanggal lahir',
            readOnly: true,
            onTap: () => controller.pickDate(context),
          ),
          _inputField(
            label: 'Alamat',
            controller: controller.alamatController,
            icon: Icons.location_on_outlined,
            hint: 'Masukkan alamat lengkap',
            maxLines: 3,
          ),
          // Jenis Kelamin
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: const Text(
              'Jenis Kelamin',
              style: TextStyle(color: _textSecondary, fontSize: 12),
            ),
          ),
          const SizedBox(height: 8),
          Obx(
            () => Row(
              children: [
                _genderOption('L', 'Laki-laki', Icons.male),
                const SizedBox(width: 10),
                _genderOption('P', 'Perempuan', Icons.female),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _inputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    TextInputType? keyboardType,
    bool readOnly = false,
    VoidCallback? onTap,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: _textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            readOnly: readOnly,
            onTap: onTap,
            maxLines: maxLines,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: _textMuted, fontSize: 13),
              prefixIcon: Icon(icon, color: _textMuted, size: 18),
              filled: true,
              fillColor: _surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF374151)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF374151)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: _primary),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _genderOption(String value, String label, IconData icon) {
    return Expanded(
      child: Obx(() {
        final isSelected = controller.selectedGender.value == value;
        return GestureDetector(
          onTap: () => controller.selectedGender.value = value,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1E1B4B) : _surface,
              border: Border.all(
                color: isSelected ? _primary : const Color(0xFF374151),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: isSelected ? _primary : _textMuted, size: 18),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : _textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // ─── STEP 3: FACE CAPTURE ─────────────────────────────────
  Widget _buildFaceCapture() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Posisikan wajah kamu di dalam frame\nlalu tekan tombol kamera',
            textAlign: TextAlign.center,
            style: TextStyle(color: _textSecondary, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 20),
          Obx(() {
            if (controller.capturedImagePath.isNotEmpty) {
              return _capturedFaceView();
            }
            return _cameraView();
          }),
        ],
      ),
    );
  }

  Widget _cameraView() {
    return Obx(() {
      if (!controller.isCameraReady.value) {
        return Container(
          width: 260,
          height: 260,
          decoration: BoxDecoration(color: _surface, shape: BoxShape.circle),
          child: const Center(
            child: CircularProgressIndicator(color: _primary),
          ),
        );
      }
      return Column(
        children: [
          ClipOval(
            child: SizedBox(
              width: 260,
              height: 260,
              child: CameraPreview(controller.cameraController!),
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: controller.captureFace,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: _primary,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 3),
              ),
              child: const Icon(
                Icons.camera_alt,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _capturedFaceView() {
    return Column(
      children: [
        ClipOval(
          child: SizedBox(
            width: 260,
            height: 260,
            child: Image.file(
              File(controller.capturedImagePath.value),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF22C55E).withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Color(0xFF4ADE80), size: 16),
              SizedBox(width: 6),
              Text(
                'Foto berhasil diambil',
                style: TextStyle(color: Color(0xFF4ADE80), fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: controller.retakePhoto,
          child: const Text(
            'Ambil Ulang',
            style: TextStyle(color: _textSecondary, fontSize: 13),
          ),
        ),
      ],
    );
  }

  // ─── STEP 4: KONFIRMASI ───────────────────────────────────
  Widget _buildKonfirmasi() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary pendaftaran
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionLabel('Ringkasan Pendaftaran'),
                  _summaryRow('Nama', controller.namaController.text),
                  _summaryRow('No. HP', controller.noHpController.text),
                  _summaryRow(
                    'Tgl Lahir',
                    controller.tanggalLahirController.text,
                  ),
                  _summaryRow('Alamat', controller.alamatController.text),
                  _summaryRow(
                    'Jenis Kelamin',
                    controller.selectedGender.value == 'L'
                        ? 'Laki-laki'
                        : 'Perempuan',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Paket dipilih
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Paket Dipilih',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        controller.selectedPackage.value?.name ?? '-',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    _formatPrice(controller.selectedPackage.value?.price ?? 0),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Info pembayaran cash
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF2D1810),
                border: Border.all(
                  color: const Color(0xFFFB923C).withOpacity(0.3),
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline,
                    color: Color(0xFFFB923C),
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Pembayaran dilakukan secara cash ke petugas gym. '
                      'Membership akan aktif setelah pembayaran dikonfirmasi oleh admin.',
                      style: TextStyle(
                        color: Color(0xFFFB923C),
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Foto wajah preview
            if (controller.capturedImagePath.value.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(controller.capturedImagePath.value),
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Data wajah siap didaftarkan',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Face recognition aktif',
                          style: TextStyle(
                            color: Color(0xFF4ADE80),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ─── NEXT BUTTON ──────────────────────────────────────────
  Widget _buildNextButton() {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: GestureDetector(
          onTap: controller.isLoading.value ? null : controller.nextStep,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: _primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: controller.isLoading.value
                ? const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                  )
                : Text(
                    _nextButtonLabel(controller.currentStep.value),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  // ─── HELPERS ──────────────────────────────────────────────
  String _stepTitle(RegistrationStep step) {
    switch (step) {
      case RegistrationStep.pilihPaket:
        return 'Pilih Paket';
      case RegistrationStep.formData:
        return 'Data Diri';
      case RegistrationStep.faceCapture:
        return 'Daftarkan Wajah';
      case RegistrationStep.konfirmasi:
        return 'Konfirmasi';
    }
  }

  String _nextButtonLabel(RegistrationStep step) {
    switch (step) {
      case RegistrationStep.pilihPaket:
        return 'Lanjut →';
      case RegistrationStep.formData:
        return 'Lanjut →';
      case RegistrationStep.faceCapture:
        return 'Lanjut →';
      case RegistrationStep.konfirmasi:
        return 'Kirim Pendaftaran';
    }
  }

  Widget _sectionLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      label.toUpperCase(),
      style: const TextStyle(
        color: _textSecondary,
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.7,
      ),
    ),
  );

  Widget _summaryRow(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: _textSecondary, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );

  String _formatPrice(double price) {
    final str = price.toStringAsFixed(0);
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
      count++;
    }
    return 'Rp ${buffer.toString().split('').reversed.join()}';
  }
}
