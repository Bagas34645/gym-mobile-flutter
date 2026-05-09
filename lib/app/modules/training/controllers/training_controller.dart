import 'dart:ui';

import 'package:get/get.dart';
import '../models/training_model.dart';

class TrainingController extends GetxController {
  final selectedCategory = 'Semua'.obs;
  final selectedExercise = Rxn<ExerciseModel>();
  final allExercises = <ExerciseModel>[].obs;

  final categories = ['Semua', 'Chest', 'Legs', 'Arms', 'Cardio'];

  List<ExerciseModel> get filteredExercises {
    if (selectedCategory.value == 'Semua') return allExercises;
    return allExercises
        .where((e) => e.category == selectedCategory.value)
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    _loadExercises();
  }

  void _loadExercises() {
    allExercises.assignAll([
      ExerciseModel(
        id: 'push-up',
        name: 'Push Up',
        description: 'Latihan dada & tricep tanpa alat',
        category: 'Chest',
        emoji: '🏋️',
        sets: '3 Set × 15 Rep',
        level: 'Pemula',
        muscles: ['Chest', 'Tricep'],
        steps: [
          'Posisi plank dengan tangan selebar bahu di lantai.',
          'Turunkan badan hingga dada hampir menyentuh lantai, siku membentuk sudut 45°.',
          'Dorong badan ke atas hingga lengan lurus kembali.',
          'Jaga punggung tetap lurus selama gerakan.',
          'Ulangi sebanyak 15 repetisi per set.',
        ],
        tips: [
          'Jangan biarkan pinggang turun atau naik',
          'Tarik napas saat turun, buang napas saat naik',
          'Variasi: wide push up untuk melatih dada luar',
        ],
      ),
      ExerciseModel(
        id: 'bench-press',
        name: 'Bench Press',
        description: 'Angkat beban untuk kekuatan dada',
        category: 'Chest',
        emoji: '💪',
        sets: '4 Set × 10 Rep',
        level: 'Menengah',
        muscles: ['Chest', 'Shoulder'],
        steps: [
          'Berbaring di bench, punggung menempel rata.',
          'Pegang barbell selebar sedikit lebih dari bahu.',
          'Turunkan barbell ke dada secara terkontrol.',
          'Dorong barbell ke atas hingga lengan hampir lurus.',
          'Jangan kunci siku di posisi atas.',
        ],
        tips: [
          'Selalu pakai spotter untuk keamanan',
          'Kaki rata di lantai sebagai tumpuan',
          'Jangan memantulkan beban ke dada',
        ],
      ),
      // ExerciseModel(
      //   id: 'pull-up',
      //   name: 'Pull Up',
      //   description: 'Melatih otot punggung atas & bicep',
      //   category: 'Back',
      //   emoji: '🤸',
      //   sets: '3 Set × 8 Rep',
      //   level: 'Menengah',
      //   muscles: ['Back', 'Bicep'],
      //   steps: [
      //     'Gantung pada palang dengan pegangan selebar bahu.',
      //     'Tarik badan ke atas hingga dagu melewati palang.',
      //     'Turunkan badan secara perlahan dan terkontrol.',
      //     'Jaga bahu tetap aktif dan tidak terlipat.',
      //     'Ulangi 8 repetisi per set.',
      //   ],
      //   tips: [
      //     'Gunakan resistance band jika masih sulit',
      //     'Fokus tarik dengan punggung bukan lengan',
      //     'Dead hang sejenak sebelum repetisi berikutnya',
      //   ],
      // ),
      ExerciseModel(
        id: 'squat',
        name: 'Squat',
        description: 'Melatih paha, bokong & betis',
        category: 'Legs',
        emoji: '🦵',
        sets: '4 Set × 12 Rep',
        level: 'Pemula',
        muscles: ['Legs', 'Glutes'],
        steps: [
          'Berdiri dengan kaki selebar bahu, jari kaki sedikit ke luar.',
          'Turunkan pinggul ke bawah seolah duduk di kursi.',
          'Lutut tidak boleh melewati ujung jari kaki.',
          'Turun hingga paha sejajar atau lebih rendah dari lantai.',
          'Dorong kembali ke atas dengan tumit sebagai tumpuan.',
        ],
        tips: [
          'Dada tegak, pandangan ke depan',
          'Tambahkan beban secara bertahap',
          'Squat dalam lebih mengaktifkan glutes',
        ],
      ),
      ExerciseModel(
        id: 'bicep-curl',
        name: 'Bicep Curl',
        description: 'Isolasi otot bicep dengan dumbbell',
        category: 'Arms',
        emoji: '💪',
        sets: '3 Set × 12 Rep',
        level: 'Pemula',
        muscles: ['Arms', 'Bicep'],
        steps: [
          'Berdiri tegak, pegang dumbbell di kedua tangan.',
          'Siku menempel di sisi tubuh sebagai tumpuan.',
          'Angkat dumbbell ke atas dengan memutar pergelangan.',
          'Tahan sebentar di atas, lalu turunkan perlahan.',
          'Ulangi 12 repetisi per set.',
        ],
        tips: [
          'Jangan ayunkan tubuh saat mengangkat',
          'Gerakkan hanya siku, bukan bahu',
          'Coba hammer curl untuk variasi',
        ],
      ),
      ExerciseModel(
        id: 'jumping-jack',
        name: 'Jumping Jack',
        description: 'Kardio ringan untuk pemanasan',
        category: 'Cardio',
        emoji: '🏃',
        sets: '3 Set × 30 detik',
        level: 'Pemula',
        muscles: ['Full Body', 'Cardio'],
        steps: [
          'Berdiri tegak dengan kaki rapat dan tangan di sisi tubuh.',
          'Lompat sambil membuka kaki selebar bahu.',
          'Bersamaan angkat kedua tangan ke atas hingga bertepuk.',
          'Lompat kembali ke posisi awal.',
          'Lakukan selama 30 detik tanpa henti.',
        ],
        tips: [
          'Cocok untuk pemanasan 5-10 menit',
          'Jaga ritme napas tetap stabil',
          'Tingkatkan durasi seiring kemampuan',
        ],
      ),
    ]);
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void selectExercise(ExerciseModel exercise) {
    selectedExercise.value = exercise;
  }

  void clearExercise() {
    selectedExercise.value = null;
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case 'Chest':
        return const Color(0xFF312E81);
      // case 'Back':
      //   return const Color(0xFF1C3329);
      case 'Legs':
        return const Color(0xFF2D1810);
      case 'Arms':
        return const Color(0xFF1C2340);
      case 'Cardio':
        return const Color(0xFF2D1810);
      default:
        return const Color(0xFF374151);
    }
  }

  Color getCategoryTextColor(String category) {
    switch (category) {
      case 'Chest':
        return const Color(0xFFA5B4FC);
      // case 'Back':
      //   return const Color(0xFF4ADE80);
      case 'Legs':
        return const Color(0xFFFB923C);
      case 'Arms':
        return const Color(0xFF60A5FA);
      case 'Cardio':
        return const Color(0xFFFB923C);
      default:
        return const Color(0xFF9CA3AF);
    }
  }
}
