// ============================================================
// controllers/profile_controller.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final namaLengkap = 'Diyas Ruwandi'.obs;
  final email = 'diyas@email.com'.obs;
  final noHp = '+62 812-3456-7890'.obs;
  final tanggalLahir = '15 Maret 2004'.obs;
  final memberSejak = 'Jan 2024'.obs;
  final isActive = true.obs;

  // Form controllers untuk edit profil
  late TextEditingController namaController;
  late TextEditingController emailController;
  late TextEditingController noHpController;
  late TextEditingController tanggalLahirController;

  String get initials {
    final parts = namaLengkap.value.split(' ');
    return parts.take(2).map((e) => e[0].toUpperCase()).join();
  }

  @override
  void onInit() {
    super.onInit();
    _initControllers();
  }

  void _initControllers() {
    namaController = TextEditingController(text: namaLengkap.value);
    emailController = TextEditingController(text: email.value);
    noHpController = TextEditingController(text: noHp.value);
    tanggalLahirController = TextEditingController(text: tanggalLahir.value);
  }

  void showEditProfil() {
    // Reset controller ke nilai terkini
    namaController.text = namaLengkap.value;
    emailController.text = email.value;
    noHpController.text = noHp.value;
    tanggalLahirController.text = tanggalLahir.value;

    Get.bottomSheet(
      _editProfilSheet(),
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1F2937),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    );
  }

  void simpanProfil() {
    namaLengkap.value = namaController.text;
    email.value = emailController.text;
    noHp.value = noHpController.text;
    tanggalLahir.value = tanggalLahirController.text;
    Get.back();
    Get.snackbar(
      'Berhasil',
      'Profil berhasil diperbarui',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4ADE80).withOpacity(0.9),
      colorText: Colors.white,
    );
  }

  void showHubungiAdmin() {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1F2937),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.chat_bubble_outline,
                color: Color(0xFF818CF8),
                size: 22,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Hubungi Admin',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Butuh bantuan? Hubungi kami melalui WhatsApp atau email.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 12,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  // TODO: launch WhatsApp
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  'WhatsApp Admin',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: Get.back,
                child: const Text(
                  'Tutup',
                  style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1F2937),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout,
                color: Color(0xFFF87171),
                size: 22,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Keluar dari akun?',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Kamu perlu login kembali untuk mengakses aplikasi.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 12,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _logout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  'Ya, Logout',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: Get.back,
                child: const Text(
                  'Batal',
                  style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _logout() {
    Get.back();
    Get.offAllNamed('/login');
  }

  Widget _editProfilSheet() {
    return Padding(
      padding: EdgeInsets.only(bottom: Get.mediaQuery.viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Edit Profil',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _editField('Nama Lengkap', namaController, Icons.person_outline),
            _editField('Email', emailController, Icons.email_outlined),
            _editField(
              'No. HP',
              noHpController,
              Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            _editField(
              'Tanggal Lahir',
              tanggalLahirController,
              Icons.calendar_today_outlined,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: Get.back,
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFF374151),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      'Batal',
                      style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: simpanProfil,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      'Simpan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _editField(
    String label,
    TextEditingController ctrl,
    IconData icon, {
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 11),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: ctrl,
            keyboardType: keyboardType,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: const Color(0xFF6B7280), size: 18),
              filled: true,
              fillColor: const Color(0xFF111827),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFF374151)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFF374151)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFF6366F1)),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    namaController.dispose();
    emailController.dispose();
    noHpController.dispose();
    tanggalLahirController.dispose();
    super.onClose();
  }
}
