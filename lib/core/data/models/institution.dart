import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'region.dart';
import 'department.dart';
import 'service.dart';

part 'institution.freezed.dart';
part 'institution.g.dart';

enum InstitutionType {
  hospital,
  clinic,
  lab,
  other,
}

enum OwnershipType {
  state,
  private,
}

@freezed
class Institution with _$Institution {
  const factory Institution({
    required String id,
    required String name,
    required InstitutionType type,
    required OwnershipType ownership,
    required Region region,
    required String address,
    required String phone,
    String? email,
    String? website,
    required double latitude,
    required double longitude,
    required bool isTop,
    required List<Department> departments,
    required List<Service> services,
    required double rating,
    required List<String> photos,
    @Default(true) bool verified,
    @Default(0) int doctorsCount,
    @Default(0) int patientsServed,
    @Default(0.0) double efficiency,
  }) = _Institution;

  factory Institution.fromJson(Map<String, dynamic> json) =>
      _$InstitutionFromJson(json);
}

extension InstitutionTypeExtension on InstitutionType {
  String get displayName {
    switch (this) {
      case InstitutionType.hospital:
        return 'Hospital';
      case InstitutionType.clinic:
        return 'Clinic';
      case InstitutionType.lab:
        return 'Laboratory';
      case InstitutionType.other:
        return 'Other';
    }
  }
}

extension OwnershipTypeExtension on OwnershipType {
  String get displayName {
    switch (this) {
      case OwnershipType.state:
        return 'State';
      case OwnershipType.private:
        return 'Private';
    }
  }
}
