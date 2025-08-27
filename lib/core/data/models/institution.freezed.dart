// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'institution.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Institution _$InstitutionFromJson(Map<String, dynamic> json) {
  return _Institution.fromJson(json);
}

/// @nodoc
mixin _$Institution {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  InstitutionType get type => throw _privateConstructorUsedError;
  OwnershipType get ownership => throw _privateConstructorUsedError;
  Region get region => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get website => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  bool get isTop => throw _privateConstructorUsedError;
  List<Department> get departments => throw _privateConstructorUsedError;
  List<Service> get services => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  List<String> get photos => throw _privateConstructorUsedError;
  bool get verified => throw _privateConstructorUsedError;
  int get doctorsCount => throw _privateConstructorUsedError;
  int get patientsServed => throw _privateConstructorUsedError;
  double get efficiency => throw _privateConstructorUsedError;

  /// Serializes this Institution to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Institution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionCopyWith<Institution> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionCopyWith<$Res> {
  factory $InstitutionCopyWith(
          Institution value, $Res Function(Institution) then) =
      _$InstitutionCopyWithImpl<$Res, Institution>;
  @useResult
  $Res call(
      {String id,
      String name,
      InstitutionType type,
      OwnershipType ownership,
      Region region,
      String address,
      String phone,
      String? email,
      String? website,
      double latitude,
      double longitude,
      bool isTop,
      List<Department> departments,
      List<Service> services,
      double rating,
      List<String> photos,
      bool verified,
      int doctorsCount,
      int patientsServed,
      double efficiency});
}

/// @nodoc
class _$InstitutionCopyWithImpl<$Res, $Val extends Institution>
    implements $InstitutionCopyWith<$Res> {
  _$InstitutionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Institution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? ownership = null,
    Object? region = null,
    Object? address = null,
    Object? phone = null,
    Object? email = freezed,
    Object? website = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? isTop = null,
    Object? departments = null,
    Object? services = null,
    Object? rating = null,
    Object? photos = null,
    Object? verified = null,
    Object? doctorsCount = null,
    Object? patientsServed = null,
    Object? efficiency = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as InstitutionType,
      ownership: null == ownership
          ? _value.ownership
          : ownership // ignore: cast_nullable_to_non_nullable
              as OwnershipType,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as Region,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      isTop: null == isTop
          ? _value.isTop
          : isTop // ignore: cast_nullable_to_non_nullable
              as bool,
      departments: null == departments
          ? _value.departments
          : departments // ignore: cast_nullable_to_non_nullable
              as List<Department>,
      services: null == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<Service>,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      photos: null == photos
          ? _value.photos
          : photos // ignore: cast_nullable_to_non_nullable
              as List<String>,
      verified: null == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as bool,
      doctorsCount: null == doctorsCount
          ? _value.doctorsCount
          : doctorsCount // ignore: cast_nullable_to_non_nullable
              as int,
      patientsServed: null == patientsServed
          ? _value.patientsServed
          : patientsServed // ignore: cast_nullable_to_non_nullable
              as int,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionImplCopyWith<$Res>
    implements $InstitutionCopyWith<$Res> {
  factory _$$InstitutionImplCopyWith(
          _$InstitutionImpl value, $Res Function(_$InstitutionImpl) then) =
      __$$InstitutionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      InstitutionType type,
      OwnershipType ownership,
      Region region,
      String address,
      String phone,
      String? email,
      String? website,
      double latitude,
      double longitude,
      bool isTop,
      List<Department> departments,
      List<Service> services,
      double rating,
      List<String> photos,
      bool verified,
      int doctorsCount,
      int patientsServed,
      double efficiency});
}

/// @nodoc
class __$$InstitutionImplCopyWithImpl<$Res>
    extends _$InstitutionCopyWithImpl<$Res, _$InstitutionImpl>
    implements _$$InstitutionImplCopyWith<$Res> {
  __$$InstitutionImplCopyWithImpl(
      _$InstitutionImpl _value, $Res Function(_$InstitutionImpl) _then)
      : super(_value, _then);

  /// Create a copy of Institution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? ownership = null,
    Object? region = null,
    Object? address = null,
    Object? phone = null,
    Object? email = freezed,
    Object? website = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? isTop = null,
    Object? departments = null,
    Object? services = null,
    Object? rating = null,
    Object? photos = null,
    Object? verified = null,
    Object? doctorsCount = null,
    Object? patientsServed = null,
    Object? efficiency = null,
  }) {
    return _then(_$InstitutionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as InstitutionType,
      ownership: null == ownership
          ? _value.ownership
          : ownership // ignore: cast_nullable_to_non_nullable
              as OwnershipType,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as Region,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      isTop: null == isTop
          ? _value.isTop
          : isTop // ignore: cast_nullable_to_non_nullable
              as bool,
      departments: null == departments
          ? _value._departments
          : departments // ignore: cast_nullable_to_non_nullable
              as List<Department>,
      services: null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<Service>,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      photos: null == photos
          ? _value._photos
          : photos // ignore: cast_nullable_to_non_nullable
              as List<String>,
      verified: null == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as bool,
      doctorsCount: null == doctorsCount
          ? _value.doctorsCount
          : doctorsCount // ignore: cast_nullable_to_non_nullable
              as int,
      patientsServed: null == patientsServed
          ? _value.patientsServed
          : patientsServed // ignore: cast_nullable_to_non_nullable
              as int,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionImpl implements _Institution {
  const _$InstitutionImpl(
      {required this.id,
      required this.name,
      required this.type,
      required this.ownership,
      required this.region,
      required this.address,
      required this.phone,
      this.email,
      this.website,
      required this.latitude,
      required this.longitude,
      required this.isTop,
      required final List<Department> departments,
      required final List<Service> services,
      required this.rating,
      required final List<String> photos,
      this.verified = true,
      this.doctorsCount = 0,
      this.patientsServed = 0,
      this.efficiency = 0.0})
      : _departments = departments,
        _services = services,
        _photos = photos;

  factory _$InstitutionImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final InstitutionType type;
  @override
  final OwnershipType ownership;
  @override
  final Region region;
  @override
  final String address;
  @override
  final String phone;
  @override
  final String? email;
  @override
  final String? website;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final bool isTop;
  final List<Department> _departments;
  @override
  List<Department> get departments {
    if (_departments is EqualUnmodifiableListView) return _departments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_departments);
  }

  final List<Service> _services;
  @override
  List<Service> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

  @override
  final double rating;
  final List<String> _photos;
  @override
  List<String> get photos {
    if (_photos is EqualUnmodifiableListView) return _photos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photos);
  }

  @override
  @JsonKey()
  final bool verified;
  @override
  @JsonKey()
  final int doctorsCount;
  @override
  @JsonKey()
  final int patientsServed;
  @override
  @JsonKey()
  final double efficiency;

  @override
  String toString() {
    return 'Institution(id: $id, name: $name, type: $type, ownership: $ownership, region: $region, address: $address, phone: $phone, email: $email, website: $website, latitude: $latitude, longitude: $longitude, isTop: $isTop, departments: $departments, services: $services, rating: $rating, photos: $photos, verified: $verified, doctorsCount: $doctorsCount, patientsServed: $patientsServed, efficiency: $efficiency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.ownership, ownership) ||
                other.ownership == ownership) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.website, website) || other.website == website) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.isTop, isTop) || other.isTop == isTop) &&
            const DeepCollectionEquality()
                .equals(other._departments, _departments) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            const DeepCollectionEquality().equals(other._photos, _photos) &&
            (identical(other.verified, verified) ||
                other.verified == verified) &&
            (identical(other.doctorsCount, doctorsCount) ||
                other.doctorsCount == doctorsCount) &&
            (identical(other.patientsServed, patientsServed) ||
                other.patientsServed == patientsServed) &&
            (identical(other.efficiency, efficiency) ||
                other.efficiency == efficiency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        type,
        ownership,
        region,
        address,
        phone,
        email,
        website,
        latitude,
        longitude,
        isTop,
        const DeepCollectionEquality().hash(_departments),
        const DeepCollectionEquality().hash(_services),
        rating,
        const DeepCollectionEquality().hash(_photos),
        verified,
        doctorsCount,
        patientsServed,
        efficiency
      ]);

  /// Create a copy of Institution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionImplCopyWith<_$InstitutionImpl> get copyWith =>
      __$$InstitutionImplCopyWithImpl<_$InstitutionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionImplToJson(
      this,
    );
  }
}

abstract class _Institution implements Institution {
  const factory _Institution(
      {required final String id,
      required final String name,
      required final InstitutionType type,
      required final OwnershipType ownership,
      required final Region region,
      required final String address,
      required final String phone,
      final String? email,
      final String? website,
      required final double latitude,
      required final double longitude,
      required final bool isTop,
      required final List<Department> departments,
      required final List<Service> services,
      required final double rating,
      required final List<String> photos,
      final bool verified,
      final int doctorsCount,
      final int patientsServed,
      final double efficiency}) = _$InstitutionImpl;

  factory _Institution.fromJson(Map<String, dynamic> json) =
      _$InstitutionImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  InstitutionType get type;
  @override
  OwnershipType get ownership;
  @override
  Region get region;
  @override
  String get address;
  @override
  String get phone;
  @override
  String? get email;
  @override
  String? get website;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  bool get isTop;
  @override
  List<Department> get departments;
  @override
  List<Service> get services;
  @override
  double get rating;
  @override
  List<String> get photos;
  @override
  bool get verified;
  @override
  int get doctorsCount;
  @override
  int get patientsServed;
  @override
  double get efficiency;

  /// Create a copy of Institution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionImplCopyWith<_$InstitutionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
