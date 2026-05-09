// controllers/membership_controller.dart

import 'dart:ui';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../data/models/membership_model.dart';

class MembershipController extends GetxController {
  // State observables
  final currentTab = 0.obs;
  final isLoading = false.obs;
  final selectedRenewalPackage = Rxn<PackageModel>();
  final activeMembership = Rxn<MembershipModel>();
  final membershipHistory = <MembershipModel>[].obs;
  final availablePackages = <PackageModel>[].obs;

  final DateFormat _dateFormat = DateFormat('d MMM yyyy', 'id_ID');

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));

    // Active membership (mock data - replace with API call)
    activeMembership.value = MembershipModel(
      id: 'MEM-001',
      packageName: 'Member Bulanan',
      packageType: 'monthly',
      startDate: DateTime(2025, 4, 1),
      endDate: DateTime(2025, 4, 30),
      price: 216000,
      isActive: true,
      benefits: [
        'Akses 24/7 ke semua fasilitas',
        '1x Sesi Personal Trainer',
        'Akses Loker & Shower',
      ],
    );

    // Available packages (mock data)
    availablePackages.assignAll([
      PackageModel(
        id: 'PKG-001',
        name: 'Harian',
        type: 'daily',
        price: 25000,
        duration: '1 hari',
        benefits: ['Semua alat', 'Loker'],
        isPopular: false,
      ),
      PackageModel(
        id: 'PKG-002',
        name: 'Bulanan',
        type: 'monthly',
        price: 180000,
        duration: '30 hari',
        benefits: ['Semua alat', '1x PT Session', 'Loker', 'Shower'],
        isPopular: true,
      ),
      PackageModel(
        id: 'PKG-003',
        name: 'Tahunan',
        type: 'yearly',
        price: 2160000,
        duration: '365 hari',
        benefits: [
          'Semua fasilitas',
          '12x PT Session',
          'Guest Pass',
          'Diskon Suplemen',
        ],
        isPopular: false,
      ),
    ]);

    // Membership history (mock data)
    membershipHistory.assignAll([
      MembershipModel(
        id: 'MEM-001',
        packageName: 'Bulanan',
        packageType: 'monthly',
        startDate: DateTime(2025, 4, 1),
        endDate: DateTime(2025, 4, 30),
        price: 180000,
        isActive: true,
        benefits: [],
      ),
      MembershipModel(
        id: 'MEM-002',
        packageName: 'Bulanan',
        packageType: 'monthly',
        startDate: DateTime(2025, 3, 1),
        endDate: DateTime(2025, 3, 31),
        price: 180000,
        isActive: false,
        benefits: [],
      ),
      MembershipModel(
        id: 'MEM-003',
        packageName: '3 Bulanan',
        packageType: 'quarterly',
        startDate: DateTime(2024, 12, 1),
        endDate: DateTime(2025, 2, 28),
        price: 508000,
        isActive: false,
        benefits: [],
      ),
      MembershipModel(
        id: 'MEM-004',
        packageName: 'Harian',
        packageType: 'daily',
        startDate: DateTime(2024, 11, 15),
        endDate: DateTime(2024, 11, 15),
        price: 25000,
        isActive: false,
        benefits: [],
      ),
    ]);

    isLoading.value = false;
  }

  void changeTab(int index) => currentTab.value = index;

  void selectRenewalPackage(PackageModel package) {
    selectedRenewalPackage.value = package;
  }

  String formatPrice(double price) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(price);
  }

  String formatDate(DateTime date) => _dateFormat.format(date);

  DateTime getRenewalEndDate(PackageModel package) {
    final base = activeMembership.value?.endDate ?? DateTime.now();
    switch (package.type) {
      case 'daily':
        return base.add(const Duration(days: 1));
      case 'monthly':
        return DateTime(base.year, base.month + 1, base.day);
      case 'quarterly':
        return DateTime(base.year, base.month + 3, base.day);
      case 'yearly':
        return DateTime(base.year + 1, base.month, base.day);
      default:
        return base;
    }
  }

  void confirmRenewal() {
    if (selectedRenewalPackage.value == null) {
      Get.snackbar(
        'Perhatian',
        'Pilih durasi perpanjangan terlebih dahulu',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    // Show payment bottom sheet or navigate to payment
    Get.defaultDialog(
      title: 'Konfirmasi Pembayaran',
      middleText:
          'Perpanjang ke paket ${selectedRenewalPackage.value!.name}\n'
          '${formatPrice(selectedRenewalPackage.value!.price)}',
      textConfirm: 'Bayar',
      textCancel: 'Batal',
      onConfirm: () {
        Get.back();
        processPayment();
      },
    );
  }

  void processPayment() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // Simulate API call
    isLoading.value = false;
    Get.snackbar(
      'Berhasil',
      'Membership berhasil diperpanjang!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4ade80),
    );
    loadData();
    changeTab(0);
  }
}
