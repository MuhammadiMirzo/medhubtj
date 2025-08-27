// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DoctorImpl _$$DoctorImplFromJson(Map<String, dynamic> json) => _$DoctorImpl(
      id: json['id'] as String,
      institutionId: json['institutionId'] as String,
      name: json['name'] as String,
      specialization: json['specialization'] as String,
      experienceYears: (json['experienceYears'] as num).toInt(),
      schedule: (json['schedule'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ),
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: (json['reviewsCount'] as num).toInt(),
      photoUrl: json['photoUrl'] as String?,
      isAvailable: json['isAvailable'] as bool? ?? true,
      departments: (json['departments'] as List<dynamic>)
          .map((e) => Department.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DoctorImplToJson(_$DoctorImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'institutionId': instance.institutionId,
      'name': instance.name,
      'specialization': instance.specialization,
      'experienceYears': instance.experienceYears,
      'schedule': instance.schedule,
      'rating': instance.rating,
      'reviewsCount': instance.reviewsCount,
      'photoUrl': instance.photoUrl,
      'isAvailable': instance.isAvailable,
      'departments': instance.departments,
    };

_$TimeRangeImpl _$$TimeRangeImplFromJson(Map<String, dynamic> json) =>
    _$TimeRangeImpl(
      start: json['start'] as String,
      end: json['end'] as String,
    );

Map<String, dynamic> _$$TimeRangeImplToJson(_$TimeRangeImpl instance) =>
    <String, dynamic>{
      'start': instance.start,
      'end': instance.end,
    };
