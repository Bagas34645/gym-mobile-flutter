// widgets/active_membership_card.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/membership_controller.dart';


class ActiveMembershipCard extends GetView<MembershipController> {
  const ActiveMembershipCard({super.key});

  static const Color _primary = Color(0xFF6366F1);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Obx(() {
        final mem = controller.activeMembership.value;
        if (mem == null) {
          return const Center(
            child: Text(
              'Tidak ada membership aktif',
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Membership Aktif'),
            _buildMembershipCard(mem),
            const SizedBox(height: 20),
            _buildAttendanceSection(),
          ],
        );
      }),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      title.toUpperCase(),
      style: const TextStyle(
        color: Color(0xFF9CA3AF),
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
      ),
    ),
  );

  Widget _buildAttendanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _sectionTitle('Riwayat Kehadiran'),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
      ],
    );
  }

  Widget _buildMembershipCard(membership) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF4F46E5), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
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
                    'Paket Saat Ini',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    membership.packageName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              _statusBadge(membership.isActive),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _dateItem('Mulai', controller.formatDate(membership.startDate)),
              const SizedBox(width: 20),
              _dateItem('Berakhir', controller.formatDate(membership.endDate)),
              const SizedBox(width: 20),
              _dateItem(
                'Sisa',
                '${membership.remainingDays} Hari',
                valueColor: const Color(0xFFFDE68A),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Progress Bulan Ini',
                style: TextStyle(color: Colors.white70, fontSize: 11),
              ),
              Text(
                '${membership.remainingDays}/${membership.totalDays} hari tersisa',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: membership.progressPercent,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {
              Get.toNamed('/membership');
              Future.delayed(const Duration(milliseconds: 300), () {
                Get.find<MembershipController>().changeTab(1);
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                border: Border.all(color: Colors.white30),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Perpanjang Membership →',
                textAlign: TextAlign.center,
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
    );
  }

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
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
      const SizedBox(height: 2),
      Text(
        value,
        style: TextStyle(
          color: valueColor ?? Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}
