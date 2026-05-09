import 'package:get/get.dart';
import '../controllers/registration_controller.dart';
import '../../member/controllers/membership_controller.dart';

class RegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MembershipController>(() => MembershipController());
    Get.lazyPut<RegistrationController>(() => RegistrationController());
  }
}
