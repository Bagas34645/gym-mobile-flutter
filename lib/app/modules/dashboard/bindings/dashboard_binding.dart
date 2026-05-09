// modules/dashboard/bindings/dashboard_binding.dart

import 'package:get/get.dart';
import 'package:latihan_pattern_getx/app/modules/member/controllers/membership_controller.dart';
import '../controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    // MembershipController harus diinisialisasi duluan
    Get.lazyPut<MembershipController>(() => MembershipController());
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}
