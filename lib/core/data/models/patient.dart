import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patient.freezed.dart';
part 'patient.g.dart';

enum PreferredLanguage {
  tajik,
  russian,
  english,
}

@freezed
class Patient with _$Patient {
  const factory Patient({
    required String id,
    required String fullName,
    required String phoneOrEmail,
    required PreferredLanguage preferredLanguage,
    @Default([]) List<String> appointments,
  }) = _Patient;

  factory Patient.fromJson(Map<String, dynamic> json) =>
      _$PatientFromJson(json);
}

extension PreferredLanguageExtension on PreferredLanguage {
  String get displayName {
    switch (this) {
      case PreferredLanguage.tajik:
        return 'Тоҷикӣ';
      case PreferredLanguage.russian:
        return 'Русский';
      case PreferredLanguage.english:
        return 'English';
    }
  }

  String get languageCode {
    switch (this) {
      case PreferredLanguage.tajik:
        return 'tg';
      case PreferredLanguage.russian:
        return 'ru';
      case PreferredLanguage.english:
        return 'en';
    }
  }
}
