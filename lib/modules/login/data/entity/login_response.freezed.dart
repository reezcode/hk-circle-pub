// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) {
  return _LoginResponse.fromJson(json);
}

/// @nodoc
mixin _$LoginResponse {
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;
  @JsonKey(name: "user")
  User? get user => throw _privateConstructorUsedError;
  @JsonKey(name: "token")
  String? get token => throw _privateConstructorUsedError;
  @JsonKey(name: "user_access")
  UserAccess? get userAccess => throw _privateConstructorUsedError;
  @JsonKey(name: "message")
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this LoginResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginResponseCopyWith<LoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseCopyWith<$Res> {
  factory $LoginResponseCopyWith(
          LoginResponse value, $Res Function(LoginResponse) then) =
      _$LoginResponseCopyWithImpl<$Res, LoginResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "user") User? user,
      @JsonKey(name: "token") String? token,
      @JsonKey(name: "user_access") UserAccess? userAccess,
      @JsonKey(name: "message") String? message});

  $UserCopyWith<$Res>? get user;
  $UserAccessCopyWith<$Res>? get userAccess;
}

/// @nodoc
class _$LoginResponseCopyWithImpl<$Res, $Val extends LoginResponse>
    implements $LoginResponseCopyWith<$Res> {
  _$LoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? user = freezed,
    Object? token = freezed,
    Object? userAccess = freezed,
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      userAccess: freezed == userAccess
          ? _value.userAccess
          : userAccess // ignore: cast_nullable_to_non_nullable
              as UserAccess?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAccessCopyWith<$Res>? get userAccess {
    if (_value.userAccess == null) {
      return null;
    }

    return $UserAccessCopyWith<$Res>(_value.userAccess!, (value) {
      return _then(_value.copyWith(userAccess: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginResponseImplCopyWith<$Res>
    implements $LoginResponseCopyWith<$Res> {
  factory _$$LoginResponseImplCopyWith(
          _$LoginResponseImpl value, $Res Function(_$LoginResponseImpl) then) =
      __$$LoginResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "user") User? user,
      @JsonKey(name: "token") String? token,
      @JsonKey(name: "user_access") UserAccess? userAccess,
      @JsonKey(name: "message") String? message});

  @override
  $UserCopyWith<$Res>? get user;
  @override
  $UserAccessCopyWith<$Res>? get userAccess;
}

/// @nodoc
class __$$LoginResponseImplCopyWithImpl<$Res>
    extends _$LoginResponseCopyWithImpl<$Res, _$LoginResponseImpl>
    implements _$$LoginResponseImplCopyWith<$Res> {
  __$$LoginResponseImplCopyWithImpl(
      _$LoginResponseImpl _value, $Res Function(_$LoginResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? user = freezed,
    Object? token = freezed,
    Object? userAccess = freezed,
    Object? message = freezed,
  }) {
    return _then(_$LoginResponseImpl(
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      userAccess: freezed == userAccess
          ? _value.userAccess
          : userAccess // ignore: cast_nullable_to_non_nullable
              as UserAccess?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginResponseImpl implements _LoginResponse {
  const _$LoginResponseImpl(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "user") this.user,
      @JsonKey(name: "token") this.token,
      @JsonKey(name: "user_access") this.userAccess,
      @JsonKey(name: "message") this.message});

  factory _$LoginResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseImplFromJson(json);

  @override
  @JsonKey(name: "success")
  final bool? success;
  @override
  @JsonKey(name: "user")
  final User? user;
  @override
  @JsonKey(name: "token")
  final String? token;
  @override
  @JsonKey(name: "user_access")
  final UserAccess? userAccess;
  @override
  @JsonKey(name: "message")
  final String? message;

  @override
  String toString() {
    return 'LoginResponse(success: $success, user: $user, token: $token, userAccess: $userAccess, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.userAccess, userAccess) ||
                other.userAccess == userAccess) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, success, user, token, userAccess, message);

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      __$$LoginResponseImplCopyWithImpl<_$LoginResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseImplToJson(
      this,
    );
  }
}

abstract class _LoginResponse implements LoginResponse {
  const factory _LoginResponse(
      {@JsonKey(name: "success") final bool? success,
      @JsonKey(name: "user") final User? user,
      @JsonKey(name: "token") final String? token,
      @JsonKey(name: "user_access") final UserAccess? userAccess,
      @JsonKey(name: "message") final String? message}) = _$LoginResponseImpl;

  factory _LoginResponse.fromJson(Map<String, dynamic> json) =
      _$LoginResponseImpl.fromJson;

  @override
  @JsonKey(name: "success")
  bool? get success;
  @override
  @JsonKey(name: "user")
  User? get user;
  @override
  @JsonKey(name: "token")
  String? get token;
  @override
  @JsonKey(name: "user_access")
  UserAccess? get userAccess;
  @override
  @JsonKey(name: "message")
  String? get message;

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "user_name")
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: "nama")
  String? get nama => throw _privateConstructorUsedError;
  @JsonKey(name: "kode_unit_kerja")
  dynamic get kodeUnitKerja => throw _privateConstructorUsedError;
  @JsonKey(name: "kode_jabatan")
  dynamic get kodeJabatan => throw _privateConstructorUsedError;
  @JsonKey(name: "divisi_kode")
  String? get divisiKode => throw _privateConstructorUsedError;
  @JsonKey(name: "tipe_user")
  int? get tipeUser => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_jabatan")
  String? get namaJabatan => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: "phone")
  dynamic get phone => throw _privateConstructorUsedError;
  @JsonKey(name: "mobile_phone")
  dynamic get mobilePhone => throw _privateConstructorUsedError;
  @JsonKey(name: "alamat")
  dynamic get alamat => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "user_name") String? userName,
      @JsonKey(name: "nama") String? nama,
      @JsonKey(name: "kode_unit_kerja") dynamic kodeUnitKerja,
      @JsonKey(name: "kode_jabatan") dynamic kodeJabatan,
      @JsonKey(name: "divisi_kode") String? divisiKode,
      @JsonKey(name: "tipe_user") int? tipeUser,
      @JsonKey(name: "nama_jabatan") String? namaJabatan,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "mobile_phone") dynamic mobilePhone,
      @JsonKey(name: "alamat") dynamic alamat});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userName = freezed,
    Object? nama = freezed,
    Object? kodeUnitKerja = freezed,
    Object? kodeJabatan = freezed,
    Object? divisiKode = freezed,
    Object? tipeUser = freezed,
    Object? namaJabatan = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? mobilePhone = freezed,
    Object? alamat = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      nama: freezed == nama
          ? _value.nama
          : nama // ignore: cast_nullable_to_non_nullable
              as String?,
      kodeUnitKerja: freezed == kodeUnitKerja
          ? _value.kodeUnitKerja
          : kodeUnitKerja // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kodeJabatan: freezed == kodeJabatan
          ? _value.kodeJabatan
          : kodeJabatan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiKode: freezed == divisiKode
          ? _value.divisiKode
          : divisiKode // ignore: cast_nullable_to_non_nullable
              as String?,
      tipeUser: freezed == tipeUser
          ? _value.tipeUser
          : tipeUser // ignore: cast_nullable_to_non_nullable
              as int?,
      namaJabatan: freezed == namaJabatan
          ? _value.namaJabatan
          : namaJabatan // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      mobilePhone: freezed == mobilePhone
          ? _value.mobilePhone
          : mobilePhone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      alamat: freezed == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "user_name") String? userName,
      @JsonKey(name: "nama") String? nama,
      @JsonKey(name: "kode_unit_kerja") dynamic kodeUnitKerja,
      @JsonKey(name: "kode_jabatan") dynamic kodeJabatan,
      @JsonKey(name: "divisi_kode") String? divisiKode,
      @JsonKey(name: "tipe_user") int? tipeUser,
      @JsonKey(name: "nama_jabatan") String? namaJabatan,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "mobile_phone") dynamic mobilePhone,
      @JsonKey(name: "alamat") dynamic alamat});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userName = freezed,
    Object? nama = freezed,
    Object? kodeUnitKerja = freezed,
    Object? kodeJabatan = freezed,
    Object? divisiKode = freezed,
    Object? tipeUser = freezed,
    Object? namaJabatan = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? mobilePhone = freezed,
    Object? alamat = freezed,
  }) {
    return _then(_$UserImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      nama: freezed == nama
          ? _value.nama
          : nama // ignore: cast_nullable_to_non_nullable
              as String?,
      kodeUnitKerja: freezed == kodeUnitKerja
          ? _value.kodeUnitKerja
          : kodeUnitKerja // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kodeJabatan: freezed == kodeJabatan
          ? _value.kodeJabatan
          : kodeJabatan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiKode: freezed == divisiKode
          ? _value.divisiKode
          : divisiKode // ignore: cast_nullable_to_non_nullable
              as String?,
      tipeUser: freezed == tipeUser
          ? _value.tipeUser
          : tipeUser // ignore: cast_nullable_to_non_nullable
              as int?,
      namaJabatan: freezed == namaJabatan
          ? _value.namaJabatan
          : namaJabatan // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      mobilePhone: freezed == mobilePhone
          ? _value.mobilePhone
          : mobilePhone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      alamat: freezed == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "user_name") this.userName,
      @JsonKey(name: "nama") this.nama,
      @JsonKey(name: "kode_unit_kerja") this.kodeUnitKerja,
      @JsonKey(name: "kode_jabatan") this.kodeJabatan,
      @JsonKey(name: "divisi_kode") this.divisiKode,
      @JsonKey(name: "tipe_user") this.tipeUser,
      @JsonKey(name: "nama_jabatan") this.namaJabatan,
      @JsonKey(name: "email") this.email,
      @JsonKey(name: "phone") this.phone,
      @JsonKey(name: "mobile_phone") this.mobilePhone,
      @JsonKey(name: "alamat") this.alamat});

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "user_name")
  final String? userName;
  @override
  @JsonKey(name: "nama")
  final String? nama;
  @override
  @JsonKey(name: "kode_unit_kerja")
  final dynamic kodeUnitKerja;
  @override
  @JsonKey(name: "kode_jabatan")
  final dynamic kodeJabatan;
  @override
  @JsonKey(name: "divisi_kode")
  final String? divisiKode;
  @override
  @JsonKey(name: "tipe_user")
  final int? tipeUser;
  @override
  @JsonKey(name: "nama_jabatan")
  final String? namaJabatan;
  @override
  @JsonKey(name: "email")
  final String? email;
  @override
  @JsonKey(name: "phone")
  final dynamic phone;
  @override
  @JsonKey(name: "mobile_phone")
  final dynamic mobilePhone;
  @override
  @JsonKey(name: "alamat")
  final dynamic alamat;

  @override
  String toString() {
    return 'User(id: $id, userName: $userName, nama: $nama, kodeUnitKerja: $kodeUnitKerja, kodeJabatan: $kodeJabatan, divisiKode: $divisiKode, tipeUser: $tipeUser, namaJabatan: $namaJabatan, email: $email, phone: $phone, mobilePhone: $mobilePhone, alamat: $alamat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.nama, nama) || other.nama == nama) &&
            const DeepCollectionEquality()
                .equals(other.kodeUnitKerja, kodeUnitKerja) &&
            const DeepCollectionEquality()
                .equals(other.kodeJabatan, kodeJabatan) &&
            (identical(other.divisiKode, divisiKode) ||
                other.divisiKode == divisiKode) &&
            (identical(other.tipeUser, tipeUser) ||
                other.tipeUser == tipeUser) &&
            (identical(other.namaJabatan, namaJabatan) ||
                other.namaJabatan == namaJabatan) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other.phone, phone) &&
            const DeepCollectionEquality()
                .equals(other.mobilePhone, mobilePhone) &&
            const DeepCollectionEquality().equals(other.alamat, alamat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userName,
      nama,
      const DeepCollectionEquality().hash(kodeUnitKerja),
      const DeepCollectionEquality().hash(kodeJabatan),
      divisiKode,
      tipeUser,
      namaJabatan,
      email,
      const DeepCollectionEquality().hash(phone),
      const DeepCollectionEquality().hash(mobilePhone),
      const DeepCollectionEquality().hash(alamat));

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "user_name") final String? userName,
      @JsonKey(name: "nama") final String? nama,
      @JsonKey(name: "kode_unit_kerja") final dynamic kodeUnitKerja,
      @JsonKey(name: "kode_jabatan") final dynamic kodeJabatan,
      @JsonKey(name: "divisi_kode") final String? divisiKode,
      @JsonKey(name: "tipe_user") final int? tipeUser,
      @JsonKey(name: "nama_jabatan") final String? namaJabatan,
      @JsonKey(name: "email") final String? email,
      @JsonKey(name: "phone") final dynamic phone,
      @JsonKey(name: "mobile_phone") final dynamic mobilePhone,
      @JsonKey(name: "alamat") final dynamic alamat}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "user_name")
  String? get userName;
  @override
  @JsonKey(name: "nama")
  String? get nama;
  @override
  @JsonKey(name: "kode_unit_kerja")
  dynamic get kodeUnitKerja;
  @override
  @JsonKey(name: "kode_jabatan")
  dynamic get kodeJabatan;
  @override
  @JsonKey(name: "divisi_kode")
  String? get divisiKode;
  @override
  @JsonKey(name: "tipe_user")
  int? get tipeUser;
  @override
  @JsonKey(name: "nama_jabatan")
  String? get namaJabatan;
  @override
  @JsonKey(name: "email")
  String? get email;
  @override
  @JsonKey(name: "phone")
  dynamic get phone;
  @override
  @JsonKey(name: "mobile_phone")
  dynamic get mobilePhone;
  @override
  @JsonKey(name: "alamat")
  dynamic get alamat;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserAccess _$UserAccessFromJson(Map<String, dynamic> json) {
  return _UserAccess.fromJson(json);
}

/// @nodoc
mixin _$UserAccess {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_jabatan")
  String? get namaJabatan => throw _privateConstructorUsedError;
  @JsonKey(name: "spb_m_auth")
  String? get spbMAuth => throw _privateConstructorUsedError;
  @JsonKey(name: "po_m_auth")
  String? get poMAuth => throw _privateConstructorUsedError;
  @JsonKey(name: "penerimaan_m_auth")
  String? get penerimaanMAuth => throw _privateConstructorUsedError;
  @JsonKey(name: "pengeluaran_m_auth")
  String? get pengeluaranMAuth => throw _privateConstructorUsedError;
  @JsonKey(name: "tipe_jabatan")
  String? get tipeJabatan => throw _privateConstructorUsedError;
  @JsonKey(name: "pengendalian_subkon")
  String? get pengendalianSubkon => throw _privateConstructorUsedError;
  @JsonKey(name: "park_invoice")
  String? get parkInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: "post_invoice")
  String? get postInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: "dbcr")
  String? get dbcr => throw _privateConstructorUsedError;
  @JsonKey(name: "dcr")
  String? get dcr => throw _privateConstructorUsedError;
  @JsonKey(name: "drt")
  String? get drt => throw _privateConstructorUsedError;
  @JsonKey(name: "drp")
  String? get drp => throw _privateConstructorUsedError;
  @JsonKey(name: "i_catalog")
  String? get iCatalog => throw _privateConstructorUsedError;
  @JsonKey(name: "c_catalog")
  String? get cCatalog => throw _privateConstructorUsedError;
  @JsonKey(name: "pengumuman_pemenang")
  String? get pengumumanPemenang => throw _privateConstructorUsedError;
  @JsonKey(name: "info_lelang")
  String? get infoLelang => throw _privateConstructorUsedError;
  @JsonKey(name: "eauction")
  String? get eauction => throw _privateConstructorUsedError;
  @JsonKey(name: "evaluasi")
  String? get evaluasi => throw _privateConstructorUsedError;
  @JsonKey(name: "daftar_kontrak")
  String? get daftarKontrak => throw _privateConstructorUsedError;
  @JsonKey(name: "divisi_do")
  dynamic get divisiDo => throw _privateConstructorUsedError;

  /// Serializes this UserAccess to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserAccess
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserAccessCopyWith<UserAccess> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAccessCopyWith<$Res> {
  factory $UserAccessCopyWith(
          UserAccess value, $Res Function(UserAccess) then) =
      _$UserAccessCopyWithImpl<$Res, UserAccess>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "nama_jabatan") String? namaJabatan,
      @JsonKey(name: "spb_m_auth") String? spbMAuth,
      @JsonKey(name: "po_m_auth") String? poMAuth,
      @JsonKey(name: "penerimaan_m_auth") String? penerimaanMAuth,
      @JsonKey(name: "pengeluaran_m_auth") String? pengeluaranMAuth,
      @JsonKey(name: "tipe_jabatan") String? tipeJabatan,
      @JsonKey(name: "pengendalian_subkon") String? pengendalianSubkon,
      @JsonKey(name: "park_invoice") String? parkInvoice,
      @JsonKey(name: "post_invoice") String? postInvoice,
      @JsonKey(name: "dbcr") String? dbcr,
      @JsonKey(name: "dcr") String? dcr,
      @JsonKey(name: "drt") String? drt,
      @JsonKey(name: "drp") String? drp,
      @JsonKey(name: "i_catalog") String? iCatalog,
      @JsonKey(name: "c_catalog") String? cCatalog,
      @JsonKey(name: "pengumuman_pemenang") String? pengumumanPemenang,
      @JsonKey(name: "info_lelang") String? infoLelang,
      @JsonKey(name: "eauction") String? eauction,
      @JsonKey(name: "evaluasi") String? evaluasi,
      @JsonKey(name: "daftar_kontrak") String? daftarKontrak,
      @JsonKey(name: "divisi_do") dynamic divisiDo});
}

/// @nodoc
class _$UserAccessCopyWithImpl<$Res, $Val extends UserAccess>
    implements $UserAccessCopyWith<$Res> {
  _$UserAccessCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserAccess
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? namaJabatan = freezed,
    Object? spbMAuth = freezed,
    Object? poMAuth = freezed,
    Object? penerimaanMAuth = freezed,
    Object? pengeluaranMAuth = freezed,
    Object? tipeJabatan = freezed,
    Object? pengendalianSubkon = freezed,
    Object? parkInvoice = freezed,
    Object? postInvoice = freezed,
    Object? dbcr = freezed,
    Object? dcr = freezed,
    Object? drt = freezed,
    Object? drp = freezed,
    Object? iCatalog = freezed,
    Object? cCatalog = freezed,
    Object? pengumumanPemenang = freezed,
    Object? infoLelang = freezed,
    Object? eauction = freezed,
    Object? evaluasi = freezed,
    Object? daftarKontrak = freezed,
    Object? divisiDo = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      namaJabatan: freezed == namaJabatan
          ? _value.namaJabatan
          : namaJabatan // ignore: cast_nullable_to_non_nullable
              as String?,
      spbMAuth: freezed == spbMAuth
          ? _value.spbMAuth
          : spbMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      poMAuth: freezed == poMAuth
          ? _value.poMAuth
          : poMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      penerimaanMAuth: freezed == penerimaanMAuth
          ? _value.penerimaanMAuth
          : penerimaanMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      pengeluaranMAuth: freezed == pengeluaranMAuth
          ? _value.pengeluaranMAuth
          : pengeluaranMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      tipeJabatan: freezed == tipeJabatan
          ? _value.tipeJabatan
          : tipeJabatan // ignore: cast_nullable_to_non_nullable
              as String?,
      pengendalianSubkon: freezed == pengendalianSubkon
          ? _value.pengendalianSubkon
          : pengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as String?,
      parkInvoice: freezed == parkInvoice
          ? _value.parkInvoice
          : parkInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      postInvoice: freezed == postInvoice
          ? _value.postInvoice
          : postInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      dbcr: freezed == dbcr
          ? _value.dbcr
          : dbcr // ignore: cast_nullable_to_non_nullable
              as String?,
      dcr: freezed == dcr
          ? _value.dcr
          : dcr // ignore: cast_nullable_to_non_nullable
              as String?,
      drt: freezed == drt
          ? _value.drt
          : drt // ignore: cast_nullable_to_non_nullable
              as String?,
      drp: freezed == drp
          ? _value.drp
          : drp // ignore: cast_nullable_to_non_nullable
              as String?,
      iCatalog: freezed == iCatalog
          ? _value.iCatalog
          : iCatalog // ignore: cast_nullable_to_non_nullable
              as String?,
      cCatalog: freezed == cCatalog
          ? _value.cCatalog
          : cCatalog // ignore: cast_nullable_to_non_nullable
              as String?,
      pengumumanPemenang: freezed == pengumumanPemenang
          ? _value.pengumumanPemenang
          : pengumumanPemenang // ignore: cast_nullable_to_non_nullable
              as String?,
      infoLelang: freezed == infoLelang
          ? _value.infoLelang
          : infoLelang // ignore: cast_nullable_to_non_nullable
              as String?,
      eauction: freezed == eauction
          ? _value.eauction
          : eauction // ignore: cast_nullable_to_non_nullable
              as String?,
      evaluasi: freezed == evaluasi
          ? _value.evaluasi
          : evaluasi // ignore: cast_nullable_to_non_nullable
              as String?,
      daftarKontrak: freezed == daftarKontrak
          ? _value.daftarKontrak
          : daftarKontrak // ignore: cast_nullable_to_non_nullable
              as String?,
      divisiDo: freezed == divisiDo
          ? _value.divisiDo
          : divisiDo // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserAccessImplCopyWith<$Res>
    implements $UserAccessCopyWith<$Res> {
  factory _$$UserAccessImplCopyWith(
          _$UserAccessImpl value, $Res Function(_$UserAccessImpl) then) =
      __$$UserAccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "nama_jabatan") String? namaJabatan,
      @JsonKey(name: "spb_m_auth") String? spbMAuth,
      @JsonKey(name: "po_m_auth") String? poMAuth,
      @JsonKey(name: "penerimaan_m_auth") String? penerimaanMAuth,
      @JsonKey(name: "pengeluaran_m_auth") String? pengeluaranMAuth,
      @JsonKey(name: "tipe_jabatan") String? tipeJabatan,
      @JsonKey(name: "pengendalian_subkon") String? pengendalianSubkon,
      @JsonKey(name: "park_invoice") String? parkInvoice,
      @JsonKey(name: "post_invoice") String? postInvoice,
      @JsonKey(name: "dbcr") String? dbcr,
      @JsonKey(name: "dcr") String? dcr,
      @JsonKey(name: "drt") String? drt,
      @JsonKey(name: "drp") String? drp,
      @JsonKey(name: "i_catalog") String? iCatalog,
      @JsonKey(name: "c_catalog") String? cCatalog,
      @JsonKey(name: "pengumuman_pemenang") String? pengumumanPemenang,
      @JsonKey(name: "info_lelang") String? infoLelang,
      @JsonKey(name: "eauction") String? eauction,
      @JsonKey(name: "evaluasi") String? evaluasi,
      @JsonKey(name: "daftar_kontrak") String? daftarKontrak,
      @JsonKey(name: "divisi_do") dynamic divisiDo});
}

/// @nodoc
class __$$UserAccessImplCopyWithImpl<$Res>
    extends _$UserAccessCopyWithImpl<$Res, _$UserAccessImpl>
    implements _$$UserAccessImplCopyWith<$Res> {
  __$$UserAccessImplCopyWithImpl(
      _$UserAccessImpl _value, $Res Function(_$UserAccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserAccess
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? namaJabatan = freezed,
    Object? spbMAuth = freezed,
    Object? poMAuth = freezed,
    Object? penerimaanMAuth = freezed,
    Object? pengeluaranMAuth = freezed,
    Object? tipeJabatan = freezed,
    Object? pengendalianSubkon = freezed,
    Object? parkInvoice = freezed,
    Object? postInvoice = freezed,
    Object? dbcr = freezed,
    Object? dcr = freezed,
    Object? drt = freezed,
    Object? drp = freezed,
    Object? iCatalog = freezed,
    Object? cCatalog = freezed,
    Object? pengumumanPemenang = freezed,
    Object? infoLelang = freezed,
    Object? eauction = freezed,
    Object? evaluasi = freezed,
    Object? daftarKontrak = freezed,
    Object? divisiDo = freezed,
  }) {
    return _then(_$UserAccessImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      namaJabatan: freezed == namaJabatan
          ? _value.namaJabatan
          : namaJabatan // ignore: cast_nullable_to_non_nullable
              as String?,
      spbMAuth: freezed == spbMAuth
          ? _value.spbMAuth
          : spbMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      poMAuth: freezed == poMAuth
          ? _value.poMAuth
          : poMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      penerimaanMAuth: freezed == penerimaanMAuth
          ? _value.penerimaanMAuth
          : penerimaanMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      pengeluaranMAuth: freezed == pengeluaranMAuth
          ? _value.pengeluaranMAuth
          : pengeluaranMAuth // ignore: cast_nullable_to_non_nullable
              as String?,
      tipeJabatan: freezed == tipeJabatan
          ? _value.tipeJabatan
          : tipeJabatan // ignore: cast_nullable_to_non_nullable
              as String?,
      pengendalianSubkon: freezed == pengendalianSubkon
          ? _value.pengendalianSubkon
          : pengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as String?,
      parkInvoice: freezed == parkInvoice
          ? _value.parkInvoice
          : parkInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      postInvoice: freezed == postInvoice
          ? _value.postInvoice
          : postInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      dbcr: freezed == dbcr
          ? _value.dbcr
          : dbcr // ignore: cast_nullable_to_non_nullable
              as String?,
      dcr: freezed == dcr
          ? _value.dcr
          : dcr // ignore: cast_nullable_to_non_nullable
              as String?,
      drt: freezed == drt
          ? _value.drt
          : drt // ignore: cast_nullable_to_non_nullable
              as String?,
      drp: freezed == drp
          ? _value.drp
          : drp // ignore: cast_nullable_to_non_nullable
              as String?,
      iCatalog: freezed == iCatalog
          ? _value.iCatalog
          : iCatalog // ignore: cast_nullable_to_non_nullable
              as String?,
      cCatalog: freezed == cCatalog
          ? _value.cCatalog
          : cCatalog // ignore: cast_nullable_to_non_nullable
              as String?,
      pengumumanPemenang: freezed == pengumumanPemenang
          ? _value.pengumumanPemenang
          : pengumumanPemenang // ignore: cast_nullable_to_non_nullable
              as String?,
      infoLelang: freezed == infoLelang
          ? _value.infoLelang
          : infoLelang // ignore: cast_nullable_to_non_nullable
              as String?,
      eauction: freezed == eauction
          ? _value.eauction
          : eauction // ignore: cast_nullable_to_non_nullable
              as String?,
      evaluasi: freezed == evaluasi
          ? _value.evaluasi
          : evaluasi // ignore: cast_nullable_to_non_nullable
              as String?,
      daftarKontrak: freezed == daftarKontrak
          ? _value.daftarKontrak
          : daftarKontrak // ignore: cast_nullable_to_non_nullable
              as String?,
      divisiDo: freezed == divisiDo
          ? _value.divisiDo
          : divisiDo // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAccessImpl implements _UserAccess {
  const _$UserAccessImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "nama_jabatan") this.namaJabatan,
      @JsonKey(name: "spb_m_auth") this.spbMAuth,
      @JsonKey(name: "po_m_auth") this.poMAuth,
      @JsonKey(name: "penerimaan_m_auth") this.penerimaanMAuth,
      @JsonKey(name: "pengeluaran_m_auth") this.pengeluaranMAuth,
      @JsonKey(name: "tipe_jabatan") this.tipeJabatan,
      @JsonKey(name: "pengendalian_subkon") this.pengendalianSubkon,
      @JsonKey(name: "park_invoice") this.parkInvoice,
      @JsonKey(name: "post_invoice") this.postInvoice,
      @JsonKey(name: "dbcr") this.dbcr,
      @JsonKey(name: "dcr") this.dcr,
      @JsonKey(name: "drt") this.drt,
      @JsonKey(name: "drp") this.drp,
      @JsonKey(name: "i_catalog") this.iCatalog,
      @JsonKey(name: "c_catalog") this.cCatalog,
      @JsonKey(name: "pengumuman_pemenang") this.pengumumanPemenang,
      @JsonKey(name: "info_lelang") this.infoLelang,
      @JsonKey(name: "eauction") this.eauction,
      @JsonKey(name: "evaluasi") this.evaluasi,
      @JsonKey(name: "daftar_kontrak") this.daftarKontrak,
      @JsonKey(name: "divisi_do") this.divisiDo});

  factory _$UserAccessImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAccessImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "nama_jabatan")
  final String? namaJabatan;
  @override
  @JsonKey(name: "spb_m_auth")
  final String? spbMAuth;
  @override
  @JsonKey(name: "po_m_auth")
  final String? poMAuth;
  @override
  @JsonKey(name: "penerimaan_m_auth")
  final String? penerimaanMAuth;
  @override
  @JsonKey(name: "pengeluaran_m_auth")
  final String? pengeluaranMAuth;
  @override
  @JsonKey(name: "tipe_jabatan")
  final String? tipeJabatan;
  @override
  @JsonKey(name: "pengendalian_subkon")
  final String? pengendalianSubkon;
  @override
  @JsonKey(name: "park_invoice")
  final String? parkInvoice;
  @override
  @JsonKey(name: "post_invoice")
  final String? postInvoice;
  @override
  @JsonKey(name: "dbcr")
  final String? dbcr;
  @override
  @JsonKey(name: "dcr")
  final String? dcr;
  @override
  @JsonKey(name: "drt")
  final String? drt;
  @override
  @JsonKey(name: "drp")
  final String? drp;
  @override
  @JsonKey(name: "i_catalog")
  final String? iCatalog;
  @override
  @JsonKey(name: "c_catalog")
  final String? cCatalog;
  @override
  @JsonKey(name: "pengumuman_pemenang")
  final String? pengumumanPemenang;
  @override
  @JsonKey(name: "info_lelang")
  final String? infoLelang;
  @override
  @JsonKey(name: "eauction")
  final String? eauction;
  @override
  @JsonKey(name: "evaluasi")
  final String? evaluasi;
  @override
  @JsonKey(name: "daftar_kontrak")
  final String? daftarKontrak;
  @override
  @JsonKey(name: "divisi_do")
  final dynamic divisiDo;

  @override
  String toString() {
    return 'UserAccess(id: $id, namaJabatan: $namaJabatan, spbMAuth: $spbMAuth, poMAuth: $poMAuth, penerimaanMAuth: $penerimaanMAuth, pengeluaranMAuth: $pengeluaranMAuth, tipeJabatan: $tipeJabatan, pengendalianSubkon: $pengendalianSubkon, parkInvoice: $parkInvoice, postInvoice: $postInvoice, dbcr: $dbcr, dcr: $dcr, drt: $drt, drp: $drp, iCatalog: $iCatalog, cCatalog: $cCatalog, pengumumanPemenang: $pengumumanPemenang, infoLelang: $infoLelang, eauction: $eauction, evaluasi: $evaluasi, daftarKontrak: $daftarKontrak, divisiDo: $divisiDo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAccessImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.namaJabatan, namaJabatan) ||
                other.namaJabatan == namaJabatan) &&
            (identical(other.spbMAuth, spbMAuth) ||
                other.spbMAuth == spbMAuth) &&
            (identical(other.poMAuth, poMAuth) || other.poMAuth == poMAuth) &&
            (identical(other.penerimaanMAuth, penerimaanMAuth) ||
                other.penerimaanMAuth == penerimaanMAuth) &&
            (identical(other.pengeluaranMAuth, pengeluaranMAuth) ||
                other.pengeluaranMAuth == pengeluaranMAuth) &&
            (identical(other.tipeJabatan, tipeJabatan) ||
                other.tipeJabatan == tipeJabatan) &&
            (identical(other.pengendalianSubkon, pengendalianSubkon) ||
                other.pengendalianSubkon == pengendalianSubkon) &&
            (identical(other.parkInvoice, parkInvoice) ||
                other.parkInvoice == parkInvoice) &&
            (identical(other.postInvoice, postInvoice) ||
                other.postInvoice == postInvoice) &&
            (identical(other.dbcr, dbcr) || other.dbcr == dbcr) &&
            (identical(other.dcr, dcr) || other.dcr == dcr) &&
            (identical(other.drt, drt) || other.drt == drt) &&
            (identical(other.drp, drp) || other.drp == drp) &&
            (identical(other.iCatalog, iCatalog) ||
                other.iCatalog == iCatalog) &&
            (identical(other.cCatalog, cCatalog) ||
                other.cCatalog == cCatalog) &&
            (identical(other.pengumumanPemenang, pengumumanPemenang) ||
                other.pengumumanPemenang == pengumumanPemenang) &&
            (identical(other.infoLelang, infoLelang) ||
                other.infoLelang == infoLelang) &&
            (identical(other.eauction, eauction) ||
                other.eauction == eauction) &&
            (identical(other.evaluasi, evaluasi) ||
                other.evaluasi == evaluasi) &&
            (identical(other.daftarKontrak, daftarKontrak) ||
                other.daftarKontrak == daftarKontrak) &&
            const DeepCollectionEquality().equals(other.divisiDo, divisiDo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        namaJabatan,
        spbMAuth,
        poMAuth,
        penerimaanMAuth,
        pengeluaranMAuth,
        tipeJabatan,
        pengendalianSubkon,
        parkInvoice,
        postInvoice,
        dbcr,
        dcr,
        drt,
        drp,
        iCatalog,
        cCatalog,
        pengumumanPemenang,
        infoLelang,
        eauction,
        evaluasi,
        daftarKontrak,
        const DeepCollectionEquality().hash(divisiDo)
      ]);

  /// Create a copy of UserAccess
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAccessImplCopyWith<_$UserAccessImpl> get copyWith =>
      __$$UserAccessImplCopyWithImpl<_$UserAccessImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAccessImplToJson(
      this,
    );
  }
}

abstract class _UserAccess implements UserAccess {
  const factory _UserAccess(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "nama_jabatan") final String? namaJabatan,
      @JsonKey(name: "spb_m_auth") final String? spbMAuth,
      @JsonKey(name: "po_m_auth") final String? poMAuth,
      @JsonKey(name: "penerimaan_m_auth") final String? penerimaanMAuth,
      @JsonKey(name: "pengeluaran_m_auth") final String? pengeluaranMAuth,
      @JsonKey(name: "tipe_jabatan") final String? tipeJabatan,
      @JsonKey(name: "pengendalian_subkon") final String? pengendalianSubkon,
      @JsonKey(name: "park_invoice") final String? parkInvoice,
      @JsonKey(name: "post_invoice") final String? postInvoice,
      @JsonKey(name: "dbcr") final String? dbcr,
      @JsonKey(name: "dcr") final String? dcr,
      @JsonKey(name: "drt") final String? drt,
      @JsonKey(name: "drp") final String? drp,
      @JsonKey(name: "i_catalog") final String? iCatalog,
      @JsonKey(name: "c_catalog") final String? cCatalog,
      @JsonKey(name: "pengumuman_pemenang") final String? pengumumanPemenang,
      @JsonKey(name: "info_lelang") final String? infoLelang,
      @JsonKey(name: "eauction") final String? eauction,
      @JsonKey(name: "evaluasi") final String? evaluasi,
      @JsonKey(name: "daftar_kontrak") final String? daftarKontrak,
      @JsonKey(name: "divisi_do") final dynamic divisiDo}) = _$UserAccessImpl;

  factory _UserAccess.fromJson(Map<String, dynamic> json) =
      _$UserAccessImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "nama_jabatan")
  String? get namaJabatan;
  @override
  @JsonKey(name: "spb_m_auth")
  String? get spbMAuth;
  @override
  @JsonKey(name: "po_m_auth")
  String? get poMAuth;
  @override
  @JsonKey(name: "penerimaan_m_auth")
  String? get penerimaanMAuth;
  @override
  @JsonKey(name: "pengeluaran_m_auth")
  String? get pengeluaranMAuth;
  @override
  @JsonKey(name: "tipe_jabatan")
  String? get tipeJabatan;
  @override
  @JsonKey(name: "pengendalian_subkon")
  String? get pengendalianSubkon;
  @override
  @JsonKey(name: "park_invoice")
  String? get parkInvoice;
  @override
  @JsonKey(name: "post_invoice")
  String? get postInvoice;
  @override
  @JsonKey(name: "dbcr")
  String? get dbcr;
  @override
  @JsonKey(name: "dcr")
  String? get dcr;
  @override
  @JsonKey(name: "drt")
  String? get drt;
  @override
  @JsonKey(name: "drp")
  String? get drp;
  @override
  @JsonKey(name: "i_catalog")
  String? get iCatalog;
  @override
  @JsonKey(name: "c_catalog")
  String? get cCatalog;
  @override
  @JsonKey(name: "pengumuman_pemenang")
  String? get pengumumanPemenang;
  @override
  @JsonKey(name: "info_lelang")
  String? get infoLelang;
  @override
  @JsonKey(name: "eauction")
  String? get eauction;
  @override
  @JsonKey(name: "evaluasi")
  String? get evaluasi;
  @override
  @JsonKey(name: "daftar_kontrak")
  String? get daftarKontrak;
  @override
  @JsonKey(name: "divisi_do")
  dynamic get divisiDo;

  /// Create a copy of UserAccess
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserAccessImplCopyWith<_$UserAccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
