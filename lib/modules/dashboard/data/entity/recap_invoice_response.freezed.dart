// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recap_invoice_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecapInvoiceResponse _$RecapInvoiceResponseFromJson(Map<String, dynamic> json) {
  return _RecapInvoiceResponse.fromJson(json);
}

/// @nodoc
mixin _$RecapInvoiceResponse {
  @JsonKey(name: "data")
  List<Datum>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this RecapInvoiceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecapInvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecapInvoiceResponseCopyWith<RecapInvoiceResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecapInvoiceResponseCopyWith<$Res> {
  factory $RecapInvoiceResponseCopyWith(RecapInvoiceResponse value,
          $Res Function(RecapInvoiceResponse) then) =
      _$RecapInvoiceResponseCopyWithImpl<$Res, RecapInvoiceResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") List<Datum>? data,
      @JsonKey(name: "success") bool? success});
}

/// @nodoc
class _$RecapInvoiceResponseCopyWithImpl<$Res,
        $Val extends RecapInvoiceResponse>
    implements $RecapInvoiceResponseCopyWith<$Res> {
  _$RecapInvoiceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecapInvoiceResponse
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
abstract class _$$RecapInvoiceResponseImplCopyWith<$Res>
    implements $RecapInvoiceResponseCopyWith<$Res> {
  factory _$$RecapInvoiceResponseImplCopyWith(_$RecapInvoiceResponseImpl value,
          $Res Function(_$RecapInvoiceResponseImpl) then) =
      __$$RecapInvoiceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") List<Datum>? data,
      @JsonKey(name: "success") bool? success});
}

/// @nodoc
class __$$RecapInvoiceResponseImplCopyWithImpl<$Res>
    extends _$RecapInvoiceResponseCopyWithImpl<$Res, _$RecapInvoiceResponseImpl>
    implements _$$RecapInvoiceResponseImplCopyWith<$Res> {
  __$$RecapInvoiceResponseImplCopyWithImpl(_$RecapInvoiceResponseImpl _value,
      $Res Function(_$RecapInvoiceResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecapInvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$RecapInvoiceResponseImpl(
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
class _$RecapInvoiceResponseImpl implements _RecapInvoiceResponse {
  const _$RecapInvoiceResponseImpl(
      {@JsonKey(name: "data") final List<Datum>? data,
      @JsonKey(name: "success") this.success})
      : _data = data;

  factory _$RecapInvoiceResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecapInvoiceResponseImplFromJson(json);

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
    return 'RecapInvoiceResponse(data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecapInvoiceResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), success);

  /// Create a copy of RecapInvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecapInvoiceResponseImplCopyWith<_$RecapInvoiceResponseImpl>
      get copyWith =>
          __$$RecapInvoiceResponseImplCopyWithImpl<_$RecapInvoiceResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecapInvoiceResponseImplToJson(
      this,
    );
  }
}

abstract class _RecapInvoiceResponse implements RecapInvoiceResponse {
  const factory _RecapInvoiceResponse(
          {@JsonKey(name: "data") final List<Datum>? data,
          @JsonKey(name: "success") final bool? success}) =
      _$RecapInvoiceResponseImpl;

  factory _RecapInvoiceResponse.fromJson(Map<String, dynamic> json) =
      _$RecapInvoiceResponseImpl.fromJson;

  @override
  @JsonKey(name: "data")
  List<Datum>? get data;
  @override
  @JsonKey(name: "success")
  bool? get success;

  /// Create a copy of RecapInvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecapInvoiceResponseImplCopyWith<_$RecapInvoiceResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Datum _$DatumFromJson(Map<String, dynamic> json) {
  return _Datum.fromJson(json);
}

/// @nodoc
mixin _$Datum {
  @JsonKey(name: "park_invoice")
  Invoice? get parkInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: "post_invoice")
  Invoice? get postInvoice => throw _privateConstructorUsedError;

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
      {@JsonKey(name: "park_invoice") Invoice? parkInvoice,
      @JsonKey(name: "post_invoice") Invoice? postInvoice});

  $InvoiceCopyWith<$Res>? get parkInvoice;
  $InvoiceCopyWith<$Res>? get postInvoice;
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
    Object? parkInvoice = freezed,
    Object? postInvoice = freezed,
  }) {
    return _then(_value.copyWith(
      parkInvoice: freezed == parkInvoice
          ? _value.parkInvoice
          : parkInvoice // ignore: cast_nullable_to_non_nullable
              as Invoice?,
      postInvoice: freezed == postInvoice
          ? _value.postInvoice
          : postInvoice // ignore: cast_nullable_to_non_nullable
              as Invoice?,
    ) as $Val);
  }

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InvoiceCopyWith<$Res>? get parkInvoice {
    if (_value.parkInvoice == null) {
      return null;
    }

    return $InvoiceCopyWith<$Res>(_value.parkInvoice!, (value) {
      return _then(_value.copyWith(parkInvoice: value) as $Val);
    });
  }

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InvoiceCopyWith<$Res>? get postInvoice {
    if (_value.postInvoice == null) {
      return null;
    }

    return $InvoiceCopyWith<$Res>(_value.postInvoice!, (value) {
      return _then(_value.copyWith(postInvoice: value) as $Val);
    });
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
      {@JsonKey(name: "park_invoice") Invoice? parkInvoice,
      @JsonKey(name: "post_invoice") Invoice? postInvoice});

  @override
  $InvoiceCopyWith<$Res>? get parkInvoice;
  @override
  $InvoiceCopyWith<$Res>? get postInvoice;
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
    Object? parkInvoice = freezed,
    Object? postInvoice = freezed,
  }) {
    return _then(_$DatumImpl(
      parkInvoice: freezed == parkInvoice
          ? _value.parkInvoice
          : parkInvoice // ignore: cast_nullable_to_non_nullable
              as Invoice?,
      postInvoice: freezed == postInvoice
          ? _value.postInvoice
          : postInvoice // ignore: cast_nullable_to_non_nullable
              as Invoice?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DatumImpl implements _Datum {
  const _$DatumImpl(
      {@JsonKey(name: "park_invoice") this.parkInvoice,
      @JsonKey(name: "post_invoice") this.postInvoice});

  factory _$DatumImpl.fromJson(Map<String, dynamic> json) =>
      _$$DatumImplFromJson(json);

  @override
  @JsonKey(name: "park_invoice")
  final Invoice? parkInvoice;
  @override
  @JsonKey(name: "post_invoice")
  final Invoice? postInvoice;

  @override
  String toString() {
    return 'Datum(parkInvoice: $parkInvoice, postInvoice: $postInvoice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DatumImpl &&
            (identical(other.parkInvoice, parkInvoice) ||
                other.parkInvoice == parkInvoice) &&
            (identical(other.postInvoice, postInvoice) ||
                other.postInvoice == postInvoice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, parkInvoice, postInvoice);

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
      {@JsonKey(name: "park_invoice") final Invoice? parkInvoice,
      @JsonKey(name: "post_invoice") final Invoice? postInvoice}) = _$DatumImpl;

  factory _Datum.fromJson(Map<String, dynamic> json) = _$DatumImpl.fromJson;

  @override
  @JsonKey(name: "park_invoice")
  Invoice? get parkInvoice;
  @override
  @JsonKey(name: "post_invoice")
  Invoice? get postInvoice;

  /// Create a copy of Datum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DatumImplCopyWith<_$DatumImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Invoice _$InvoiceFromJson(Map<String, dynamic> json) {
  return _Invoice.fromJson(json);
}

/// @nodoc
mixin _$Invoice {
  @JsonKey(name: "total")
  int? get total => throw _privateConstructorUsedError;
  @JsonKey(name: "verified")
  int? get verified => throw _privateConstructorUsedError;
  @JsonKey(name: "unverified")
  int? get unverified => throw _privateConstructorUsedError;

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceCopyWith<Invoice> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceCopyWith<$Res> {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) then) =
      _$InvoiceCopyWithImpl<$Res, Invoice>;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "verified") int? verified,
      @JsonKey(name: "unverified") int? unverified});
}

/// @nodoc
class _$InvoiceCopyWithImpl<$Res, $Val extends Invoice>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = freezed,
    Object? verified = freezed,
    Object? unverified = freezed,
  }) {
    return _then(_value.copyWith(
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      verified: freezed == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as int?,
      unverified: freezed == unverified
          ? _value.unverified
          : unverified // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceImplCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$$InvoiceImplCopyWith(
          _$InvoiceImpl value, $Res Function(_$InvoiceImpl) then) =
      __$$InvoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "verified") int? verified,
      @JsonKey(name: "unverified") int? unverified});
}

/// @nodoc
class __$$InvoiceImplCopyWithImpl<$Res>
    extends _$InvoiceCopyWithImpl<$Res, _$InvoiceImpl>
    implements _$$InvoiceImplCopyWith<$Res> {
  __$$InvoiceImplCopyWithImpl(
      _$InvoiceImpl _value, $Res Function(_$InvoiceImpl) _then)
      : super(_value, _then);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = freezed,
    Object? verified = freezed,
    Object? unverified = freezed,
  }) {
    return _then(_$InvoiceImpl(
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      verified: freezed == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as int?,
      unverified: freezed == unverified
          ? _value.unverified
          : unverified // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceImpl implements _Invoice {
  const _$InvoiceImpl(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "verified") this.verified,
      @JsonKey(name: "unverified") this.unverified});

  factory _$InvoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceImplFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "verified")
  final int? verified;
  @override
  @JsonKey(name: "unverified")
  final int? unverified;

  @override
  String toString() {
    return 'Invoice(total: $total, verified: $verified, unverified: $unverified)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.verified, verified) ||
                other.verified == verified) &&
            (identical(other.unverified, unverified) ||
                other.unverified == unverified));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, verified, unverified);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      __$$InvoiceImplCopyWithImpl<_$InvoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceImplToJson(
      this,
    );
  }
}

abstract class _Invoice implements Invoice {
  const factory _Invoice(
      {@JsonKey(name: "total") final int? total,
      @JsonKey(name: "verified") final int? verified,
      @JsonKey(name: "unverified") final int? unverified}) = _$InvoiceImpl;

  factory _Invoice.fromJson(Map<String, dynamic> json) = _$InvoiceImpl.fromJson;

  @override
  @JsonKey(name: "total")
  int? get total;
  @override
  @JsonKey(name: "verified")
  int? get verified;
  @override
  @JsonKey(name: "unverified")
  int? get unverified;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
