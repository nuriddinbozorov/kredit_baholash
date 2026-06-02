import 'package:equatable/equatable.dart';

class Client extends Equatable {
  final int? id;
  final String fullName;
  final DateTime birthDate;
  final String gender;
  final String maritalStatus;
  final int dependentsCount;
  final String educationLevel;
  final String employmentStatus;
  final double employmentYears;
  final String region;
  final String phone;
  final DateTime createdAt;

  const Client({
    this.id,
    required this.fullName,
    required this.birthDate,
    required this.gender,
    required this.maritalStatus,
    required this.dependentsCount,
    required this.educationLevel,
    required this.employmentStatus,
    required this.employmentYears,
    required this.region,
    required this.phone,
    required this.createdAt,
  });

  int get age {
    final now = DateTime.now();
    int years = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      years--;
    }
    return years;
  }

  Client copyWith({
    int? id,
    String? fullName,
    DateTime? birthDate,
    String? gender,
    String? maritalStatus,
    int? dependentsCount,
    String? educationLevel,
    String? employmentStatus,
    double? employmentYears,
    String? region,
    String? phone,
    DateTime? createdAt,
  }) {
    return Client(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      dependentsCount: dependentsCount ?? this.dependentsCount,
      educationLevel: educationLevel ?? this.educationLevel,
      employmentStatus: employmentStatus ?? this.employmentStatus,
      employmentYears: employmentYears ?? this.employmentYears,
      region: region ?? this.region,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    fullName,
    birthDate,
    gender,
    maritalStatus,
    dependentsCount,
    educationLevel,
    employmentStatus,
    employmentYears,
    region,
    phone,
  ];
}
