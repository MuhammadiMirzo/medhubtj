// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'institution.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstitutionImpl _$$InstitutionImplFromJson(Map<String, dynamic> json) =>
    _$InstitutionImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$InstitutionTypeEnumMap, json['type']),
      ownership: $enumDecode(_$OwnershipTypeEnumMap, json['ownership']),
      region: $enumDecode(_$RegionEnumMap, json['region']),
      address: json['address'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String?,
      website: json['website'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      isTop: json['isTop'] as bool,
      departments: (json['departments'] as List<dynamic>)
          .map((e) => Department.fromJson(e as Map<String, dynamic>))
          .toList(),
      services: (json['services'] as List<dynamic>)
          .map((e) => Service.fromJson(e as Map<String, dynamic>))
          .toList(),
      rating: (json['rating'] as num).toDouble(),
      photos:
          (json['photos'] as List<dynamic>).map((e) => e as String).toList(),
      verified: json['verified'] as bool? ?? true,
      doctorsCount: (json['doctorsCount'] as num?)?.toInt() ?? 0,
      patientsServed: (json['patientsServed'] as num?)?.toInt() ?? 0,
      efficiency: (json['efficiency'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$InstitutionImplToJson(_$InstitutionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$InstitutionTypeEnumMap[instance.type]!,
      'ownership': _$OwnershipTypeEnumMap[instance.ownership]!,
      'region': _$RegionEnumMap[instance.region]!,
      'address': instance.address,
      'phone': instance.phone,
      'email': instance.email,
      'website': instance.website,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'isTop': instance.isTop,
      'departments': instance.departments,
      'services': instance.services,
      'rating': instance.rating,
      'photos': instance.photos,
      'verified': instance.verified,
      'doctorsCount': instance.doctorsCount,
      'patientsServed': instance.patientsServed,
      'efficiency': instance.efficiency,
    };

const _$InstitutionTypeEnumMap = {
  InstitutionType.hospital: 'hospital',
  InstitutionType.clinic: 'clinic',
  InstitutionType.lab: 'lab',
  InstitutionType.other: 'other',
};

const _$OwnershipTypeEnumMap = {
  OwnershipType.state: 'state',
  OwnershipType.private: 'private',
};

const _$RegionEnumMap = {
  Region.dushanbe: 'dushanbe',
  Region.gornoBadakhshan: 'gornoBadakhshan',
  Region.khatlon: 'khatlon',
  Region.sughd: 'sughd',
  Region.rayonsOfRepublicanSubordination: 'rayonsOfRepublicanSubordination',
};
