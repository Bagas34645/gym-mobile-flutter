// widgets/history_widget.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/membership_controller.dart';
import '../../../data/models/membership_model.dart';

class HistoryWidget extends GetView<MembershipController> {
  const HistoryWidget({super.key});

  static const Color _surface = Color(0xFF1F2937);
  static const Color _textSecondary = Color(0xFF9CA3AF);
  static const Color _textMuted = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Riwayat Membership'),
          Obx(() {
            if (controller.membershipHistory.isEmpty) {
              return const Center(
                  child: Text('Belum ada riwayat membership',
                      style: TextStyle(color: _textSecondary)));
            }
            return Column(
              children: controller.membershipHistory
                  .map((m) => _buildHistoryItem(m))
                  .toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(title.toUpperCase(),
            style: const TextStyle(
                color: _textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.8)),
      );

  Widget _buildHistoryItem(MembershipModel membership) {
    final isActive = membership.isActive;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFF312E81),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.calendar_month_outlined,
                size: 18, color: Color(0xFF818CF8)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(membership.packageName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(
                  membership.startDate == membership.endDate
                      ? controller.formatDate(membership.startDate)
                      : '${controller.formatDate(membership.startDate)} — ${controller.formatDate(membership.endDate)}',
                  style: const TextStyle(color: _textMuted, fontSize: 11),
                ),
              ],
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(controller.formatPrice(membership.price),
                style: const TextStyle(
                    color: Color(0xFFA5B4FC),
                    fontSize: 14,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFF22C55E).withOpacity(0.15)
                    : Colors.red.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(isActive ? 'Aktif' : 'Berakhir',
                  style: TextStyle(
                      color: isActive
                          ? const Color(0xFF4ADE80)
                          : const Color(0xFFF87171),
                      fontSize: 10,
                      fontWeight: FontWeight.w600)),
            ),
          ]),
        ],
      ),
    );
  }
}