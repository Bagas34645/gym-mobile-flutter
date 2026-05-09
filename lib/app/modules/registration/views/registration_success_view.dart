// ============================================================
// views/registration_success_view.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegistrationSuccessView extends StatelessWidget {
  const RegistrationSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_outline,
                    color: Color(0xFF4ADE80), size: 44),
              ),
              const SizedBox(height: 24),
              const Text(
                'Pendaftaran Berhasil!',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              const Text(
                'Data kamu sudah kami terima.\nSilahkan lakukan pembayaran cash\nke petugas gym untuk mengaktifkan membership.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color(0xFF9CA3AF), fontSize: 14, height: 1.6),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2937),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(children: [
                  _infoRow(Icons.access_time_rounded,
                      'Status', 'Menunggu Pembayaran',
                      valueColor: const Color(0xFFFBBC04)),
                  const SizedBox(height: 10),
                  _infoRow(Icons.payments_outlined,
                      'Pembayaran', 'Cash ke Petugas'),
                  const SizedBox(height: 10),
                  _infoRow(Icons.notifications_outlined,
                      'Aktivasi', 'Notifikasi setelah dikonfirmasi admin'),
                ]),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Get.offAllNamed('/home'),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text('Kembali ke Beranda',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value,
      {Color? valueColor}) =>
      Row(children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFF312E81),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: const Color(0xFF818CF8)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: const TextStyle(
                    color: Color(0xFF6B7280), fontSize: 10)),
            Text(value,
                style: TextStyle(
                    color: valueColor ?? Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500)),
          ]),
        ),
      ]);
}




// ============================================================
// UPDATE dashboard_controller.dart
// Tambahkan logika cek status member
// ============================================================

// Di DashboardController, tambahkan:
//
// final isMember = false.obs;
//
// @override
// void onInit() {
//   super.onInit();
//   _setGreeting();
//   _loadSchedule();
//   _loadAttendance();
//   _checkMemberStatus(); // ← tambahkan ini
// }
//
// Future<void> _checkMemberStatus() async {
//   final user = FirebaseAuth.instance.currentUser;
//   if (user == null) return;
//
//   final result = await ApiService.checkMemberStatus(user.uid);
//   if (result != null && result['is_member'] == true) {
//     isMember.value = true;
//     // Update membership data di MembershipController
//   } else {
//     isMember.value = false;
//   }
// }
//
// void goToRegister() => Get.toNamed('/registration');


// ============================================================
// UPDATE dashboard_view.dart
// Ganti _buildMembershipStatus() menjadi:
// ============================================================

// Widget _buildMembershipStatus() {
//   return Obx(() {
//     if (!controller.isMember.value) {
//       return _buildBukanMember(); // ← tampil banner jika bukan member
//     }
//     final memCtrl = Get.find<MembershipController>();
//     return Obx(() {
//       final mem = memCtrl.activeMembership.value;
//       if (mem == null) return _buildBukanMember();
//       return _buildMembershipCard(mem, memCtrl);
//     });
//   });
// }
//
// Widget _buildBukanMember() {
//   return Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: const Color(0xFF1F2937),
//       borderRadius: BorderRadius.circular(16),
//       border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.3)),
//     ),
//     child: Column(children: [
//       const Icon(Icons.card_membership_outlined,
//           color: Color(0xFF6366F1), size: 36),
//       const SizedBox(height: 10),
//       const Text('Anda Bukan Member',
//           style: TextStyle(color: Colors.white,
//               fontSize: 15, fontWeight: FontWeight.w700)),
//       const SizedBox(height: 6),
//       const Text('Daftar sekarang untuk mengakses\nfasilitas gym kami',
//           textAlign: TextAlign.center,
//           style: TextStyle(color: Color(0xFF9CA3AF),
//               fontSize: 12, height: 1.5)),
//       const SizedBox(height: 14),
//       GestureDetector(
//         onTap: () => Get.toNamed('/registration'),
//         child: Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(vertical: 11),
//           decoration: BoxDecoration(
//             color: const Color(0xFF6366F1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: const Text('Daftar Sekarang',
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.white,
//                   fontSize: 13, fontWeight: FontWeight.w600)),
//         ),
//       ),
//     ]),
//   );
// }