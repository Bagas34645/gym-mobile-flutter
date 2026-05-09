// views/membership_view.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_pattern_getx/app/shared/widgets/bottom_nav_widget.dart';
import '../controllers/membership_controller.dart';
import '../widgets/package_list_widget.dart';
import '../widgets/renewal_widget.dart';
import '../widgets/history_widget.dart';

class MembershipView extends GetView<MembershipController> {
  const MembershipView({super.key});

  static const Color _bg = Color(0xFF111827);
  // static const Color _surface = Color(0xFF1F2937);
  static const Color _primary = Color(0xFF6366F1);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0xFF9CA3AF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: Obx(
                () => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(color: _primary),
                      )
                    : IndexedStack(
                        // ← pindahkan langsung ke dalam Obx
                        index: controller.currentTab.value,
                        children: const [
                          PackageListWidget(),
                          RenewalWidget(),
                          HistoryWidget(),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavWidget(currentIndex: 2),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat datang kembali 👋',
                style: TextStyle(color: _textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 2),
              const Text(
                'Diyas Ruwandi',
                style: TextStyle(
                  color: _textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          CircleAvatar(
            radius: 20,
            backgroundColor: _primary,
            child: const Text(
              'DR',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = ['Paket', 'Renewal', 'Riwayat'];
    return Obx(
      () => Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFF1F2937),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: List.generate(tabs.length, (i) {
            final isActive = controller.currentTab.value == i;
            return Expanded(
              child: GestureDetector(
                onTap: () => controller.changeTab(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: isActive ? _primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    tabs[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isActive ? Colors.white : _textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
