// models/membership_model.dart

class MembershipModel {
  final String id;
  final String packageName;
  final String packageType; // 'daily', 'monthly', 'yearly'
  final DateTime startDate;
  final DateTime endDate;
  final double price;
  final bool isActive;
  final List<String> benefits;

  MembershipModel({
    required this.id,
    required this.packageName,
    required this.packageType,
    required this.startDate,
    required this.endDate,
    required this.price,
    required this.isActive,
    required this.benefits,
  });

  int get remainingDays {
    final now = DateTime.now();
    if (!isActive || endDate.isBefore(now)) return 0;
    return endDate.difference(now).inDays + 1;
  }

  int get totalDays => endDate.difference(startDate).inDays + 1;

  double get progressPercent {
    final elapsed = DateTime.now().difference(startDate).inDays;
    return (elapsed / totalDays).clamp(0.0, 1.0);
  }

  factory MembershipModel.fromJson(Map<String, dynamic> json) {
    return MembershipModel(
      id: json['id'],
      packageName: json['package_name'],
      packageType: json['package_type'],
      startDate: DateTime.parse(json['start_date']),
      endDate: DateTime.parse(json['end_date']),
      price: json['price'].toDouble(),
      isActive: json['is_active'],
      benefits: List<String>.from(json['benefits']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'package_name': packageName,
    'package_type': packageType,
    'start_date': startDate.toIso8601String(),
    'end_date': endDate.toIso8601String(),
    'price': price,
    'is_active': isActive,
    'benefits': benefits,
  };
}

class PackageModel {
  final String id;
  final String name;
  final String type;
  final double price;
  final String duration;
  final List<String> benefits;
  final bool isPopular;

  PackageModel({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.duration,
    required this.benefits,
    this.isPopular = false,
  });
}
