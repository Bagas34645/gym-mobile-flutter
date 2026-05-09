// modules/dashboard/views/dashboard_view.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_pattern_getx/app/data/models/membership_model.dart';
import 'package:latihan_pattern_getx/app/modules/member/controllers/membership_controller.dart';
import 'package:latihan_pattern_getx/app/shared/widgets/bottom_nav_widget.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  static const Color _bg = Color(0xFF111827);
  static const Color _surface = Color(0xFF1F2937);
  static const Color _primary = Color(0xFF6366F1);
  static const Color _textSecondary = Color(0xFF9CA3AF);
  static const Color _textMuted = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Obx(
                () => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(color: _primary),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildMembershipStatus(),
                            const SizedBox(height: 20),
                            _buildStatistik(),
                            const SizedBox(height: 20),
                            _buildRiwayatKehadiran(),
                            const SizedBox(height: 20),
                            // _buildMenuCepat(),
                            // const SizedBox(height: 20),
                            // _buildJadwalHariIni(),
                            // const SizedBox(height: 20),
                            _buildMotivasi(),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavWidget(currentIndex: 0),
    );
  }

  // ─── HEADER ───────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.greetingMessage.value,
                  style: const TextStyle(color: _textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  controller.userName.value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              // Notifikasi
              Obx(
                () => GestureDetector(
                  onTap: () {},
                  child: Stack(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: _surface,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(
                          Icons.notifications_outlined,
                          color: _textSecondary,
                          size: 20,
                        ),
                      ),
                      if (controller.hasNotification.value)
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              border: Border.all(color: _bg, width: 1.5),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Avatar
              CircleAvatar(
                radius: 19,
                backgroundColor: _primary,
                child: Obx(
                  () => Text(
                    controller.userName.value
                        .split(' ')
                        .take(2)
                        .map((e) => e[0])
                        .join(),
                    style: const TextStyle(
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
    );
  }

  // ─── STATUS MEMBERSHIP ────────────────────────────────────
  Widget _buildMembershipStatus() {
    final memCtrl = Get.find<MembershipController>();
    return Obx(() {
      final mem = memCtrl.activeMembership.value;
      if (mem == null) return _buildNoMembership();
      return _buildMembershipCard(mem, memCtrl);
    });
  }

  Widget _buildNoMembership() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: Colors.amber,
            size: 20,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Tidak ada membership aktif. Daftar sekarang!',
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
          GestureDetector(
            onTap: controller.goToMembership,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Daftar',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembershipCard(
    MembershipModel mem,
    MembershipController memCtrl,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Paket aktif',
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    mem.packageName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              _statusBadge(mem.isActive),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _dateItem('Mulai', memCtrl.formatDate(mem.startDate)),
              const SizedBox(width: 20),
              _dateItem('Berakhir', memCtrl.formatDate(mem.endDate)),
              const SizedBox(width: 20),
              _dateItem(
                'Sisa',
                '${mem.remainingDays} Hari',
                valueColor: const Color(0xFFFDE68A),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: mem.progressPercent,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Get.toNamed('/membership');
              Future.delayed(const Duration(milliseconds: 300), () {
                Get.find<MembershipController>().changeTab(
                  1,
                ); // langsung ke tab Renewal
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                border: Border.all(color: Colors.white30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Perpanjang Membership →',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── STATISTIK ────────────────────────────────────────────
  Widget _buildStatistik() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Statistik Bulan Ini'),
        Obx(
          () => GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.5,
            children: [
              _statCard(
                icon: Icons.directions_run_rounded,
                iconBg: const Color(0xFF312E81),
                iconColor: const Color(0xFF818CF8),
                value: '${controller.totalKehadiran.value}x',
                label: 'Total Kehadiran',
                sub: '↑ 2x dari bulan lalu',
                subColor: const Color(0xFF4ADE80),
              ),
              _statCard(
                icon: Icons.access_time_rounded,
                iconBg: const Color(0xFF1C3329),
                iconColor: const Color(0xFF4ADE80),
                value:
                    '${controller.membershipController.activeMembership.value?.remainingDays ?? 0}',
                label: 'Hari Tersisa',
                sub: 'Berakhir 30 Apr',
                subColor: _textMuted,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRiwayatKehadiran() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _sectionTitle('Riwayat Kehadiran'),
            Obx(
              () => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${controller.attendanceList.length}x bulan ini',
                  style: const TextStyle(
                    color: Color(0xFF818CF8),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Obx(
          () => Column(
            children: controller.attendanceList
                .map((record) => _attendanceItem(record))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _attendanceItem(AttendanceRecord record) {
    final hour = record.checkIn.hour.toString().padLeft(2, '0');
    final minute = record.checkIn.minute.toString().padLeft(2, '0');
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    final tanggal =
        '${record.day}, ${record.checkIn.day} ${months[record.checkIn.month]} ${record.checkIn.year}';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF312E81),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.login_rounded,
              size: 18,
              color: Color(0xFF818CF8),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tanggal,
                  style: const TextStyle(
                    color: Color(0xFFE5E7EB),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 12,
                      color: Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Check-in $hour:$minute',
                      style: const TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF22C55E).withOpacity(0.15),
              border: Border.all(
                color: const Color(0xFF22C55E).withOpacity(0.3),
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Masuk',
              style: TextStyle(
                color: Color(0xFF4ADE80),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String value,
    required String label,
    required String sub,
    required Color subColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: _textSecondary, fontSize: 10),
          ),
          const SizedBox(height: 3),
          Text(sub, style: TextStyle(color: subColor, fontSize: 10)),
        ],
      ),
    );
  }

  // ─── MENU CEPAT ───────────────────────────────────────────
  // Widget _buildMenuCepat() {
  //   final menus = [
  //     {
  //       'icon': Icons.person_outline_rounded,
  //       'iconBg': const Color(0xFF1C2340),
  //       'iconColor': const Color(0xFF60A5FA),
  //       'name': 'Personal Trainer',
  //       'sub': 'Booking sesi PT',
  //     },
  //     {
  //       'icon': Icons.fitness_center_rounded,
  //       'iconBg': const Color(0xFF2D1810),
  //       'iconColor': const Color(0xFFFB923C),
  //       'name': 'Panduan Latihan',
  //       'sub': 'Tips & program gym',
  //     },
  //   ];

  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       _sectionTitle('Menu'),
  //       GridView.count(
  //         crossAxisCount: 2,
  //         shrinkWrap: true,
  //         physics: const NeverScrollableScrollPhysics(),
  //         crossAxisSpacing: 10,
  //         mainAxisSpacing: 10,
  //         childAspectRatio: 1.6,
  //         children: menus.map((m) {
  //           return GestureDetector(
  //             onTap: m['onTap'] as VoidCallback?,
  //             child: Container(
  //               padding: const EdgeInsets.all(12),
  //               decoration: BoxDecoration(
  //                 color: _surface,
  //                 borderRadius: BorderRadius.circular(14),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Container(
  //                     width: 34,
  //                     height: 34,
  //                     decoration: BoxDecoration(
  //                       color: m['iconBg'] as Color,
  //                       borderRadius: BorderRadius.circular(9),
  //                     ),
  //                     child: Icon(
  //                       m['icon'] as IconData,
  //                       size: 17,
  //                       color: m['iconColor'] as Color,
  //                     ),
  //                   ),
  //                   const SizedBox(height: 8),
  //                   Text(
  //                     m['name'] as String,
  //                     style: const TextStyle(
  //                       color: Color(0xFFE5E7EB),
  //                       fontSize: 12,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                   const SizedBox(height: 2),
  //                   Text(
  //                     m['sub'] as String,
  //                     style: const TextStyle(color: _textMuted, fontSize: 10),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           );
  //         }).toList(),
  //       ),
  //     ],
  //   );
  // }

  // ─── JADWAL HARI INI ──────────────────────────────────────
  // Widget _buildJadwalHariIni() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       _sectionTitle('Kelas Hari Ini'),
  //       Obx(
  //         () => Column(
  //           children: controller.scheduleList
  //               .map((s) => _scheduleItem(s))
  //               .toList(),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _scheduleItem(ScheduleItem item) {
  //   return Container(
  //     margin: const EdgeInsets.only(bottom: 8),
  //     padding: const EdgeInsets.all(12),
  //     decoration: BoxDecoration(
  //       color: _surface,
  //       borderRadius: BorderRadius.circular(12),
  //     ),
  //     child: Row(
  //       children: [
  //         Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
  //           decoration: BoxDecoration(
  //             color: const Color(0xFF312E81),
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           child: Column(
  //             children: [
  //               Text(
  //                 item.time,
  //                 style: const TextStyle(
  //                   color: Color(0xFF818CF8),
  //                   fontSize: 12,
  //                   fontWeight: FontWeight.w700,
  //                 ),
  //               ),
  //               Text(
  //                 item.duration,
  //                 style: const TextStyle(color: Color(0xFF6366F1), fontSize: 9),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const SizedBox(width: 12),
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 item.name,
  //                 style: const TextStyle(
  //                   color: Color(0xFFE5E7EB),
  //                   fontSize: 13,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //               const SizedBox(height: 2),
  //               Text(
  //                 'Instruktur: ${item.trainer}',
  //                 style: const TextStyle(color: _textMuted, fontSize: 10),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  //           decoration: BoxDecoration(
  //             color: item.isAvailable
  //                 ? const Color(0xFF22C55E).withOpacity(0.15)
  //                 : Colors.red.withOpacity(0.15),
  //             border: Border.all(
  //               color: item.isAvailable
  //                   ? const Color(0xFF22C55E).withOpacity(0.3)
  //                   : Colors.red.withOpacity(0.3),
  //             ),
  //             borderRadius: BorderRadius.circular(20),
  //           ),
  //           child: Text(
  //             item.isAvailable ? 'Tersedia' : 'Penuh',
  //             style: TextStyle(
  //               color: item.isAvailable
  //                   ? const Color(0xFF4ADE80)
  //                   : const Color(0xFFF87171),
  //               fontSize: 10,
  //               fontWeight: FontWeight.w600,
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // ─── MOTIVASI ─────────────────────────────────────────────
  Widget _buildMotivasi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF312E81),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text('💪', style: TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Obx(
              () => Text(
                controller.motivationText,
                style: const TextStyle(
                  color: _textSecondary,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── HELPERS ──────────────────────────────────────────────
  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      title.toUpperCase(),
      style: const TextStyle(
        color: _textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
    ),
  );

  Widget _statusBadge(bool isActive) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: isActive
          ? const Color(0xFF22C55E).withOpacity(0.2)
          : Colors.red.withOpacity(0.2),
      border: Border.all(
        color: isActive
            ? const Color(0xFF22C55E).withOpacity(0.5)
            : Colors.red.withOpacity(0.5),
      ),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF4ADE80) : Colors.red,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          isActive ? 'Aktif' : 'Tidak Aktif',
          style: TextStyle(
            color: isActive ? const Color(0xFF4ADE80) : Colors.red,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );

  Widget _dateItem(String label, String value, {Color? valueColor}) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
      const SizedBox(height: 2),
      Text(
        value,
        style: TextStyle(
          color: valueColor ?? Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}
