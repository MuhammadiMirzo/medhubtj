import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'appointment_request.freezed.dart';
part 'appointment_request.g.dart';

enum AppointmentStatus {
  pending,
  accepted,
  rejected,
}

@freezed
class AppointmentRequest with _$AppointmentRequest {
  const factory AppointmentRequest({
    required String id,
    required String patientId,
    required String doctorId,
    required DateTime desiredDate,
    String? note,
    @Default(AppointmentStatus.pending) AppointmentStatus status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AppointmentRequest;

  factory AppointmentRequest.fromJson(Map<String, dynamic> json) =>
      _$AppointmentRequestFromJson(json);
}

extension AppointmentStatusExtension on AppointmentStatus {
  String get displayName {
    switch (this) {
      case AppointmentStatus.pending:
        return 'Pending';
      case AppointmentStatus.accepted:
        return 'Accepted';
      case AppointmentStatus.rejected:
        return 'Rejected';
    }
  }

  bool get isCompleted => this == AppointmentStatus.accepted || this == AppointmentStatus.rejected;
}
