// modules/dashboard/controllers/dashboard_controller.dart

import 'package:get/get.dart';
import 'package:latihan_pattern_getx/app/modules/member/controllers/membership_controller.dart';

class ScheduleItem {
  final String time;
  final String duration;
  final String name;
  final String trainer;
  final bool isAvailable;

  ScheduleItem({
    required this.time,
    required this.duration,
    required this.name,
    required this.trainer,
    required this.isAvailable,
  });
}

// Model sederhana untuk riwayat kehadiran
class AttendanceRecord {
  final DateTime checkIn;
  final String day;

  AttendanceRecord({required this.checkIn, required this.day});
}

class DashboardController extends GetxController {
  // Ambil data membership dari MembershipController
  final MembershipController membershipController =
      Get.isRegistered<MembershipController>()
      ? Get.find<MembershipController>()
      : Get.put(MembershipController());

  final isLoading = false.obs;
  final totalKehadiran = 8.obs;
  final totalKalori = 1240.obs;
  final totalAktivitas = '6.2 km'.obs;
  final userName = 'Diyas Ruwandi'.obs;
  final greetingMessage = ''.obs;
  final hasNotification = true.obs;

  final scheduleList = <ScheduleItem>[].obs;
  final attendanceList = <AttendanceRecord>[].obs;

  @override
  void onInit() {
    super.onInit();
    _setGreeting();
    // _loadSchedule();
    _loadAttendance();
  }

  void _setGreeting() {
    greetingMessage.value = 'Selamat Datang 👋';
  }

  void goToDashboard() => Get.offAllNamed('/home');
  // void goToSchedule() => Get.toNamed('/schedule');
  void goToMembership() => Get.toNamed('/membership');
  void goToProfile() => Get.toNamed('/profile');

  // void _loadSchedule() {
  //   isLoading.value = true;
  // Mock data — ganti dengan API call
  // scheduleList.assignAll([
  //   ScheduleItem(
  //     time: '07:00',
  //     duration: '60 mnt',
  //     name: 'Yoga Morning Flow',
  //     trainer: 'Sari Dewi',
  //     isAvailable: false,
  //   ),
  //   ScheduleItem(
  //     time: '09:00',
  //     duration: '45 mnt',
  //     name: 'Zumba Cardio',
  //     trainer: 'Rina Putri',
  //     isAvailable: true,
  //   ),
  //   ScheduleItem(
  //     time: '17:00',
  //     duration: '60 mnt',
  //     name: 'Body Combat',
  //     trainer: 'Dani Pratama',
  //     isAvailable: true,
  //   ),
  // ]);
  //   isLoading.value = false;
  // }

  void _loadAttendance() {
    // Mock data — ganti dengan API call
    attendanceList.assignAll([
      AttendanceRecord(checkIn: DateTime(2025, 4, 8, 7, 30), day: 'Selasa'),
      AttendanceRecord(checkIn: DateTime(2025, 4, 7, 8, 15), day: 'Senin'),
      AttendanceRecord(checkIn: DateTime(2025, 4, 5, 9, 0), day: 'Sabtu'),
      AttendanceRecord(checkIn: DateTime(2025, 4, 4, 7, 45), day: 'Jumat'),
      AttendanceRecord(checkIn: DateTime(2025, 4, 2, 8, 30), day: 'Rabu'),
    ]);
  }

  String get motivationText {
    final count = totalKehadiran.value;
    if (count >= 10)
      return 'Luar biasa! Kamu sudah hadir ${count}x bulan ini. Konsistensi luar biasa!';
    if (count >= 5)
      return 'Tetap semangat! Kamu sudah hadir ${count}x bulan ini. Terus pertahankan konsistensimu.';
    return 'Ayo mulai! Kamu baru hadir ${count}x bulan ini. Tingkatkan frekuensi latihanmu.';
  }
}
