// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recap_invoice_project_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecapInvoiceProjectResponse _$RecapInvoiceProjectResponseFromJson(
    Map<String, dynamic> json) {
  return _RecapInvoiceProjectResponse.fromJson(json);
}

/// @nodoc
mixin _$RecapInvoiceProjectResponse {
  @JsonKey(name: "data")
  List<Datum>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this RecapInvoiceProjectResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecapInvoiceProjectResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecapInvoiceProjectResponseCopyWith<RecapInvoiceProjectResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecapInvoiceProjectResponseCopyWith<$Res> {
  factory $RecapInvoiceProjectResponseCopyWith(
          RecapInvoiceProjectResponse value,
          $Res Function(RecapInvoiceProjectResponse) then) =
      _$RecapInvoiceProjectResponseCopyWithImpl<$Res,
          RecapInvoiceProjectResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") List<Datum>? data,
      @JsonKey(name: "success") bool? success});
}

/// @nodoc
class _$RecapInvoiceProjectResponseCopyWithImpl<$Res,
        $Val extends RecapInvoiceProjectResponse>
    implements $RecapInvoiceProjectResponseCopyWith<$Res> {
  _$RecapInvoiceProjectResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecapInvoiceProjectResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Datum>?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecapInvoiceProjectResponseImplCopyWith<$Res>
    implements $RecapInvoiceProjectResponseCopyWith<$Res> {
  factory _$$RecapInvoiceProjectResponseImplCopyWith(
          _$RecapInvoiceProjectResponseImpl value,
          $Res Function(_$RecapInvoiceProjectResponseImpl) then) =
      __$$RecapInvoiceProjectResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") List<Datum>? data,
      @JsonKey(name: "success") bool? success});
}

/// @nodoc
class __$$RecapInvoiceProjectResponseImplCopyWithImpl<$Res>
    extends _$RecapInvoiceProjectResponseCopyWithImpl<$Res,
        _$RecapInvoiceProjectResponseImpl>
    implements _$$RecapInvoiceProjectResponseImplCopyWith<$Res> {
  __$$RecapInvoiceProjectResponseImplCopyWithImpl(
      _$RecapInvoiceProjectResponseImpl _value,
      $Res Function(_$RecapInvoiceProjectResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecapInvoiceProjectResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$RecapInvoiceProjectResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Datum>?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecapInvoiceProjectResponseImpl
    implements _RecapInvoiceProjectResponse {
  const _$RecapInvoiceProjectResponseImpl(
      {@JsonKey(name: "data") final List<Datum>? data,
      @JsonKey(name: "success") this.success})
      : _data = data;

  factory _$RecapInvoiceProjectResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RecapInvoiceProjectResponseImplFromJson(json);

  final List<Datum>? _data;
  @override
  @JsonKey(name: "data")
  List<Datum>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "success")
  final bool? success;

  @override
  String toString() {
    return 'RecapInvoiceProjectResponse(data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecapInvoiceProjectResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), success);

  /// Create a copy of RecapInvoiceProjectResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecapInvoiceProjectResponseImplCopyWith<_$RecapInvoiceProjectResponseImpl>
      get copyWith => __$$RecapInvoiceProjectResponseImplCopyWithImpl<
          _$RecapInvoiceProjectResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecapInvoiceProjectResponseImplToJson(
      this,
    );
  }
}

abstract class _RecapInvoiceProjectResponse
    implements RecapInvoiceProjectResponse {
  const factory _RecapInvoiceProjectResponse(
          {@JsonKey(name: "data") final List<Datum>? data,
          @JsonKey(name: "success") final bool? success}) =
      _$RecapInvoiceProjectResponseImpl;

  factory _RecapInvoiceProjectResponse.fromJson(Map<String, dynamic> json) =
      _$RecapInvoiceProjectResponseImpl.fromJson;

  @override
  @JsonKey(name: "data")
  List<Datum>? get data;
  @override
  @JsonKey(name: "success")
  bool? get success;

  /// Create a copy of RecapInvoiceProjectResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecapInvoiceProjectResponseImplCopyWith<_$RecapInvoiceProjectResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Datum _$DatumFromJson(Map<String, dynamic> json) {
  return _Datum.fromJson(json);
}

/// @nodoc
mixin _$Datum {
  @JsonKey(name: "nomor_proyek")
  String? get nomorProyek => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_proyek")
  String? get namaProyek => throw _privateConstructorUsedError;
  @JsonKey(name: "alamat")
  String? get alamat => throw _privateConstructorUsedError;
  @JsonKey(name: "total_park_invoice")
  dynamic get totalParkInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: "total_post_invoice")
  dynamic get totalPostInvoice => throw _privateConstructorUsedError;

  /// Serializes this Datum to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DatumCopyWith<Datum> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DatumCopyWith<$Res> {
  factory $DatumCopyWith(Datum value, $Res Function(Datum) then) =
      _$DatumCopyWithImpl<$Res, Datum>;
  @useResult
  $Res call(
      {@JsonKey(name: "nomor_proyek") String? nomorProyek,
      @JsonKey(name: "nama_proyek") String? namaProyek,
      @JsonKey(name: "alamat") String? alamat,
      @JsonKey(name: "total_park_invoice") dynamic totalParkInvoice,
      @JsonKey(name: "total_post_invoice") dynamic totalPostInvoice});
}

/// @nodoc
class _$DatumCopyWithImpl<$Res, $Val extends Datum>
    implements $DatumCopyWith<$Res> {
  _$DatumCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nomorProyek = freezed,
    Object? namaProyek = freezed,
    Object? alamat = freezed,
    Object? totalParkInvoice = freezed,
    Object? totalPostInvoice = freezed,
  }) {
    return _then(_value.copyWith(
      nomorProyek: freezed == nomorProyek
          ? _value.nomorProyek
          : nomorProyek // ignore: cast_nullable_to_non_nullable
              as String?,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as String?,
      alamat: freezed == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalParkInvoice: freezed == totalParkInvoice
          ? _value.totalParkInvoice
          : totalParkInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      totalPostInvoice: freezed == totalPostInvoice
          ? _value.totalPostInvoice
          : totalPostInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DatumImplCopyWith<$Res> implements $DatumCopyWith<$Res> {
  factory _$$DatumImplCopyWith(
          _$DatumImpl value, $Res Function(_$DatumImpl) then) =
      __$$DatumImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "nomor_proyek") String? nomorProyek,
      @JsonKey(name: "nama_proyek") String? namaProyek,
      @JsonKey(name: "alamat") String? alamat,
      @JsonKey(name: "total_park_invoice") dynamic totalParkInvoice,
      @JsonKey(name: "total_post_invoice") dynamic totalPostInvoice});
}

/// @nodoc
class __$$DatumImplCopyWithImpl<$Res>
    extends _$DatumCopyWithImpl<$Res, _$DatumImpl>
    implements _$$DatumImplCopyWith<$Res> {
  __$$DatumImplCopyWithImpl(
      _$DatumImpl _value, $Res Function(_$DatumImpl) _then)
      : super(_value, _then);

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nomorProyek = freezed,
    Object? namaProyek = freezed,
    Object? alamat = freezed,
    Object? totalParkInvoice = freezed,
    Object? totalPostInvoice = freezed,
  }) {
    return _then(_$DatumImpl(
      nomorProyek: freezed == nomorProyek
          ? _value.nomorProyek
          : nomorProyek // ignore: cast_nullable_to_non_nullable
              as String?,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as String?,
      alamat: freezed == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalParkInvoice: freezed == totalParkInvoice
          ? _value.totalParkInvoice
          : totalParkInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      totalPostInvoice: freezed == totalPostInvoice
          ? _value.totalPostInvoice
          : totalPostInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DatumImpl implements _Datum {
  const _$DatumImpl(
      {@JsonKey(name: "nomor_proyek") this.nomorProyek,
      @JsonKey(name: "nama_proyek") this.namaProyek,
      @JsonKey(name: "alamat") this.alamat,
      @JsonKey(name: "total_park_invoice") this.totalParkInvoice,
      @JsonKey(name: "total_post_invoice") this.totalPostInvoice});

  factory _$DatumImpl.fromJson(Map<String, dynamic> json) =>
      _$$DatumImplFromJson(json);

  @override
  @JsonKey(name: "nomor_proyek")
  final String? nomorProyek;
  @override
  @JsonKey(name: "nama_proyek")
  final String? namaProyek;
  @override
  @JsonKey(name: "alamat")
  final String? alamat;
  @override
  @JsonKey(name: "total_park_invoice")
  final dynamic totalParkInvoice;
  @override
  @JsonKey(name: "total_post_invoice")
  final dynamic totalPostInvoice;

  @override
  String toString() {
    return 'Datum(nomorProyek: $nomorProyek, namaProyek: $namaProyek, alamat: $alamat, totalParkInvoice: $totalParkInvoice, totalPostInvoice: $totalPostInvoice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DatumImpl &&
            (identical(other.nomorProyek, nomorProyek) ||
                other.nomorProyek == nomorProyek) &&
            (identical(other.namaProyek, namaProyek) ||
                other.namaProyek == namaProyek) &&
            (identical(other.alamat, alamat) || other.alamat == alamat) &&
            const DeepCollectionEquality()
                .equals(other.totalParkInvoice, totalParkInvoice) &&
            const DeepCollectionEquality()
                .equals(other.totalPostInvoice, totalPostInvoice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      nomorProyek,
      namaProyek,
      alamat,
      const DeepCollectionEquality().hash(totalParkInvoice),
      const DeepCollectionEquality().hash(totalPostInvoice));

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DatumImplCopyWith<_$DatumImpl> get copyWith =>
      __$$DatumImplCopyWithImpl<_$DatumImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DatumImplToJson(
      this,
    );
  }
}

abstract class _Datum implements Datum {
  const factory _Datum(
      {@JsonKey(name: "nomor_proyek") final String? nomorProyek,
      @JsonKey(name: "nama_proyek") final String? namaProyek,
      @JsonKey(name: "alamat") final String? alamat,
      @JsonKey(name: "total_park_invoice") final dynamic totalParkInvoice,
      @JsonKey(name: "total_post_invoice")
      final dynamic totalPostInvoice}) = _$DatumImpl;

  factory _Datum.fromJson(Map<String, dynamic> json) = _$DatumImpl.fromJson;

  @override
  @JsonKey(name: "nomor_proyek")
  String? get nomorProyek;
  @override
  @JsonKey(name: "nama_proyek")
  String? get namaProyek;
  @override
  @JsonKey(name: "alamat")
  String? get alamat;
  @override
  @JsonKey(name: "total_park_invoice")
  dynamic get totalParkInvoice;
  @override
  @JsonKey(name: "total_post_invoice")
  dynamic get totalPostInvoice;

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DatumImplCopyWith<_$DatumImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
