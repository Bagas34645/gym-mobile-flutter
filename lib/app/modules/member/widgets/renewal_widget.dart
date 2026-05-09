// widgets/renewal_widget.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/membership_controller.dart';
import '../../../data/models/membership_model.dart';

class RenewalWidget extends GetView<MembershipController> {
  const RenewalWidget({super.key});

  static const Color _surface = Color(0xFF1F2937);
  static const Color _primary = Color(0xFF6366F1);
  static const Color _primaryDark = Color(0xFF1E1B4B);
  static const Color _textSecondary = Color(0xFF9CA3AF);
  static const Color _textMuted = Color(0xFF6B7280);

  // Renewal duration options (could be fetched from API)
  List<Map<String, dynamic>> get _renewalOptions => [
    {
      'label': '1 Bulan',
      'sublabel': '+30 hari aktif',
      'type': 'monthly',
      'price': 180000.0,
      'badge': null,
    },
    {
      'label': '3 Bulan',
      'sublabel': '+90 hari aktif',
      'type': 'quarterly',
      'price': 508000.0,
      'badge': 'Hemat 6%',
    },
    {
      'label': '1 Tahun',
      'sublabel': '+365 hari aktif',
      'type': 'yearly',
      'price': 2160000.0,
      'badge': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Perpanjang Membership'),
          _buildCurrentMembershipCard(),
          const SizedBox(height: 20),
          _sectionTitle('Pilih Durasi Perpanjangan'),
          ..._renewalOptions.map((opt) => _buildRenewalOption(opt)),
          const SizedBox(height: 14),
          _buildSummaryCard(),
          const SizedBox(height: 14),
          _buildPayButton(),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              'Cash di Tempat GYM',
              style: TextStyle(color: _textMuted, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      title.toUpperCase(),
      style: const TextStyle(
        color: _textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
      ),
    ),
  );

  Widget _buildCurrentMembershipCard() {
    return Obx(() {
      final mem = controller.activeMembership.value;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Membership Saat Ini',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              mem != null
                  ? '${mem.packageName} — Berakhir ${controller.formatDate(mem.endDate)}'
                  : 'Tidak ada membership aktif',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (mem != null) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E).withOpacity(0.2),
                  border: Border.all(
                    color: const Color(0xFF22C55E).withOpacity(0.5),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4ADE80),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${mem.remainingDays} hari tersisa',
                      style: const TextStyle(
                        color: Color(0xFF4ADE80),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildRenewalOption(Map<String, dynamic> opt) {
    // Create a PackageModel from option map
    final pkg = PackageModel(
      id: opt['type'],
      name: opt['label'],
      type: opt['type'],
      price: opt['price'],
      duration: opt['sublabel'],
      benefits: [],
    );

    return Obx(() {
      final isSelected =
          controller.selectedRenewalPackage.value?.id == opt['type'];
      return GestureDetector(
        onTap: () => controller.selectRenewalPackage(pkg),
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isSelected ? _primaryDark : _surface,
            border: Border.all(
              color: isSelected ? _primary : const Color(0xFF374151),
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (opt['badge'] != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 3),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          opt['badge']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    Text(
                      opt['label'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      opt['sublabel'],
                      style: const TextStyle(color: _textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    controller.formatPrice(opt['price']),
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFF818CF8)
                          : Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (isSelected)
                    const Icon(Icons.check_circle, color: _primary, size: 18),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildSummaryCard() {
    return Obx(() {
      final pkg = controller.selectedRenewalPackage.value;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            _summaryRow('Paket terpilih', pkg?.name ?? '-'),
            const SizedBox(height: 8),
            _summaryRow(
              'Total pembayaran',
              pkg != null ? controller.formatPrice(pkg.price) : '-',
              valueColor: const Color(0xFFA5B4FC),
              valueFontSize: 15,
            ),
            const Divider(color: Color(0xFF374151), height: 20),
            _summaryRow(
              'Aktif hingga',
              pkg != null
                  ? controller.formatDate(controller.getRenewalEndDate(pkg))
                  : '-',
            ),
          ],
        ),
      );
    });
  }

  Widget _summaryRow(
    String label,
    String value, {
    Color? valueColor,
    double? valueFontSize,
  }) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(color: _textSecondary, fontSize: 13)),
      Text(
        value,
        style: TextStyle(
          color: valueColor ?? Colors.white,
          fontSize: valueFontSize ?? 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );

  Widget _buildPayButton() {
    return GestureDetector(
      onTap: controller.confirmRenewal,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: _primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Text(
          'Bayar Sekarang',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
