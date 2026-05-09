import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  static const Color _bg = Color(0xFF111827);
  static const Color _surface = Color(0xFF1F2937);
  static const Color _primary = Color(0xFF6366F1);
  static const Color _textSecondary = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              _buildLogo(),
              const SizedBox(height: 48),
              _buildGoogleButton(controller),
              const Spacer(),
              _buildFooter(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ─── LOGO ─────────────────────────────────────────────────
  Widget _buildLogo() {
    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: _primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.fitness_center_rounded,
            color: Colors.white,
            size: 34,
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Gym App',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Masuk untuk melanjutkan',
          style: TextStyle(color: _textSecondary, fontSize: 13),
        ),
      ],
    );
  }

  // ─── GOOGLE BUTTON ────────────────────────────────────────
  Widget _buildGoogleButton(AuthController controller) {
    return Obx(
      () => GestureDetector(
        onTap: controller.isLoading.value
            ? null
            : () => controller.loginWithGoogle(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: _surface,
            border: Border.all(color: const Color(0xFF374151)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: controller.isLoading.value
              ? const Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: _primary,
                      strokeWidth: 2,
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _googleIcon(),
                    const SizedBox(width: 12),
                    const Text(
                      'Masuk dengan Google',
                      style: TextStyle(
                        color: Color(0xFFE5E7EB),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _googleIcon() {
    return Image.asset('assets/images/google.png', width: 20, height: 20);
  }

  // ─── FOOTER ───────────────────────────────────────────────
  Widget _buildFooter() {
    return Text.rich(
      TextSpan(
        text: 'Dengan masuk, kamu menyetujui ',
        style: const TextStyle(
          color: _textSecondary,
          fontSize: 11,
          height: 1.6,
        ),
        children: [
          TextSpan(
            text: 'Syarat & Ketentuan',
            style: const TextStyle(color: _primary),
          ),
          const TextSpan(text: ' kami'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
