// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PatientImpl _$$PatientImplFromJson(Map<String, dynamic> json) =>
    _$PatientImpl(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      phoneOrEmail: json['phoneOrEmail'] as String,
      preferredLanguage:
          $enumDecode(_$PreferredLanguageEnumMap, json['preferredLanguage']),
      appointments: (json['appointments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$PatientImplToJson(_$PatientImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'phoneOrEmail': instance.phoneOrEmail,
      'preferredLanguage':
          _$PreferredLanguageEnumMap[instance.preferredLanguage]!,
      'appointments': instance.appointments,
    };

const _$PreferredLanguageEnumMap = {
  PreferredLanguage.tajik: 'tajik',
  PreferredLanguage.russian: 'russian',
  PreferredLanguage.english: 'english',
};
