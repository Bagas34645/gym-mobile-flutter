// ============================================================
// views/profile_view.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../shared/widgets/bottom_nav_widget.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildAvatar(),
              _buildDataPribadi(),
              _buildAkunSection(),
              const SizedBox(height: 8),
              const Center(
                child: Text('Gym App v1.0.0',
                    style: TextStyle(color: Color(0xFF4B5563), fontSize: 11)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavWidget(currentIndex: 3),
    );
  }

  // ─── AVATAR ───────────────────────────────────────────────
  Widget _buildAvatar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Column(children: [
        Stack(
          children: [
            Obx(() => CircleAvatar(
                  radius: 38,
                  backgroundColor: _primary,
                  child: Text(
                    controller.initials,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700),
                  ),
                )),
            Positioned(
              bottom: 0, right: 0,
              child: GestureDetector(
                onTap: controller.showEditProfil,
                child: Container(
                  width: 26, height: 26,
                  decoration: BoxDecoration(
                    color: _primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: _bg, width: 2),
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 12),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Obx(() => Text(controller.namaLengkap.value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700))),
        const SizedBox(height: 4),
        Obx(() => Text('Member sejak ${controller.memberSejak.value}',
            style: const TextStyle(color: _textSecondary, fontSize: 12))),
        const SizedBox(height: 10),
        Obx(() => Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF312E81),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 6, height: 6,
                  decoration: BoxDecoration(
                    color: controller.isActive.value
                        ? const Color(0xFF4ADE80)
                        : Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  controller.isActive.value ? 'Member Aktif' : 'Tidak Aktif',
                  style: const TextStyle(
                      color: Color(0xFFA5B4FC),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
              ]),
            )),
      ]),
    );
  }

  // ─── DATA PRIBADI ─────────────────────────────────────────
  Widget _buildDataPribadi() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _sectionLabel('Data Pribadi'),
        Container(
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Obx(() => Column(children: [
                _infoRow(
                  icon: Icons.person_outline,
                  iconBg: const Color(0xFF312E81),
                  iconColor: const Color(0xFF818CF8),
                  label: 'Nama Lengkap',
                  value: controller.namaLengkap.value,
                ),
                _divider(),
                _infoRow(
                  icon: Icons.email_outlined,
                  iconBg: const Color(0xFF1C2340),
                  iconColor: const Color(0xFF60A5FA),
                  label: 'Email',
                  value: controller.email.value,
                ),
                _divider(),
                _infoRow(
                  icon: Icons.phone_outlined,
                  iconBg: const Color(0xFF1C3329),
                  iconColor: const Color(0xFF4ADE80),
                  label: 'No. HP',
                  value: controller.noHp.value,
                ),
                _divider(),
                _infoRow(
                  icon: Icons.calendar_today_outlined,
                  iconBg: const Color(0xFF2D1810),
                  iconColor: const Color(0xFFFB923C),
                  label: 'Tanggal Lahir',
                  value: controller.tanggalLahir.value,
                  isLast: true,
                ),
              ])),
        ),
      ]),
    );
  }

  // ─── AKUN SECTION ─────────────────────────────────────────
  Widget _buildAkunSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _sectionLabel('Akun'),
        Container(
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(children: [
            _menuRow(
              icon: Icons.edit_outlined,
              iconBg: const Color(0xFF312E81),
              iconColor: const Color(0xFF818CF8),
              label: 'Edit Profil',
              sub: 'Ubah data pribadi',
              onTap: controller.showEditProfil,
            ),
            _divider(),
            _menuRow(
              icon: Icons.chat_bubble_outline,
              iconBg: const Color(0xFF1C3329),
              iconColor: const Color(0xFF4ADE80),
              label: 'Hubungi Admin',
              sub: 'Bantuan & support',
              onTap: controller.showHubungiAdmin,
            ),
            _divider(),
            _menuRow(
              icon: Icons.logout,
              iconBg: Colors.red.withOpacity(0.15),
              iconColor: const Color(0xFFF87171),
              label: 'Logout',
              labelColor: const Color(0xFFF87171),
              sub: 'Keluar dari akun',
              showArrow: false,
              onTap: controller.showLogoutDialog,
              isLast: true,
            ),
          ]),
        ),
      ]),
    );
  }

  // ─── HELPERS ──────────────────────────────────────────────
  Widget _sectionLabel(String label) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(label.toUpperCase(),
            style: const TextStyle(
                color: _textMuted,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.7)),
      );

  Widget _divider() => const Divider(
      height: 1, thickness: 1, color: Color(0xFF374151),
      indent: 14, endIndent: 14);

  Widget _infoRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(children: [
        Container(
          width: 34, height: 34,
          decoration: BoxDecoration(
              color: iconBg, borderRadius: BorderRadius.circular(9)),
          child: Icon(icon, size: 16, color: iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: const TextStyle(color: Colors.white,
                    fontSize: 13, fontWeight: FontWeight.w500)),
            const SizedBox(height: 2),
            Text(value,
                style: const TextStyle(color: _textMuted, fontSize: 11)),
          ]),
        ),
      ]),
    );
  }

  Widget _menuRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String sub,
    required VoidCallback onTap,
    Color? labelColor,
    bool showArrow = true,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
                color: iconBg, borderRadius: BorderRadius.circular(9)),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          color: labelColor ?? Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(sub,
                      style: const TextStyle(
                          color: _textMuted, fontSize: 11)),
                ]),
          ),
          if (showArrow)
            const Icon(Icons.chevron_right,
                color: Color(0xFF4B5563), size: 18),
        ]),
      ),
    );
  }
}


// ============================================================
// bindings/profile_binding.dart
// ============================================================

