// main.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
// import 'package:latihan_pattern_getx/app/modules/dashboard/bindings/dashboard_binding.dart';
// import 'package:latihan_pattern_getx/app/modules/dashboard/views/dashboard_view.dart';
import 'package:latihan_pattern_getx/app/routes/app_pages.dart';
// import 'package:latihan_pattern_getx/app/modules/member/bindings/membership_binding.dart';
// import 'package:latihan_pattern_getx/app/modules/member/views/membership_view.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'package:latihan_pattern_getx/app/modules/login/views/login_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // WAJIB
  await initializeDateFormatting('id_ID', null);
  runApp(const GymMemberApp());
}

class GymMemberApp extends StatelessWidget {
  const GymMemberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Gym Membership',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: const Color(0xFF111827),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF6366F1),
          surface: const Color(0xFF1F2937),
        ),
      ),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      // GetPage(name: '/login', page: () => const LoginView()),
    );
  }
}
