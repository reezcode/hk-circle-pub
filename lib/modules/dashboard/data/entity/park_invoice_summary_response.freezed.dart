// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_invoice_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ParkInvoiceSummaryResponse _$ParkInvoiceSummaryResponseFromJson(
    Map<String, dynamic> json) {
  return _ParkInvoiceSummaryResponse.fromJson(json);
}

/// @nodoc
mixin _$ParkInvoiceSummaryResponse {
  @JsonKey(name: "data")
  ParkInvoiceSummaryData? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this ParkInvoiceSummaryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkInvoiceSummaryResponseCopyWith<ParkInvoiceSummaryResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkInvoiceSummaryResponseCopyWith<$Res> {
  factory $ParkInvoiceSummaryResponseCopyWith(ParkInvoiceSummaryResponse value,
          $Res Function(ParkInvoiceSummaryResponse) then) =
      _$ParkInvoiceSummaryResponseCopyWithImpl<$Res,
          ParkInvoiceSummaryResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") ParkInvoiceSummaryData? data,
      @JsonKey(name: "success") bool? success});

  $ParkInvoiceSummaryDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$ParkInvoiceSummaryResponseCopyWithImpl<$Res,
        $Val extends ParkInvoiceSummaryResponse>
    implements $ParkInvoiceSummaryResponseCopyWith<$Res> {
  _$ParkInvoiceSummaryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkInvoiceSummaryResponse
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
              as ParkInvoiceSummaryData?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of ParkInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ParkInvoiceSummaryDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $ParkInvoiceSummaryDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ParkInvoiceSummaryResponseImplCopyWith<$Res>
    implements $ParkInvoiceSummaryResponseCopyWith<$Res> {
  factory _$$ParkInvoiceSummaryResponseImplCopyWith(
          _$ParkInvoiceSummaryResponseImpl value,
          $Res Function(_$ParkInvoiceSummaryResponseImpl) then) =
      __$$ParkInvoiceSummaryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") ParkInvoiceSummaryData? data,
      @JsonKey(name: "success") bool? success});

  @override
  $ParkInvoiceSummaryDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$ParkInvoiceSummaryResponseImplCopyWithImpl<$Res>
    extends _$ParkInvoiceSummaryResponseCopyWithImpl<$Res,
        _$ParkInvoiceSummaryResponseImpl>
    implements _$$ParkInvoiceSummaryResponseImplCopyWith<$Res> {
  __$$ParkInvoiceSummaryResponseImplCopyWithImpl(
      _$ParkInvoiceSummaryResponseImpl _value,
      $Res Function(_$ParkInvoiceSummaryResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParkInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$ParkInvoiceSummaryResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ParkInvoiceSummaryData?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkInvoiceSummaryResponseImpl implements _ParkInvoiceSummaryResponse {
  const _$ParkInvoiceSummaryResponseImpl(
      {@JsonKey(name: "data") this.data,
      @JsonKey(name: "success") this.success});

  factory _$ParkInvoiceSummaryResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ParkInvoiceSummaryResponseImplFromJson(json);

  @override
  @JsonKey(name: "data")
  final ParkInvoiceSummaryData? data;
  @override
  @JsonKey(name: "success")
  final bool? success;

  @override
  String toString() {
    return 'ParkInvoiceSummaryResponse(data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkInvoiceSummaryResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data, success);

  /// Create a copy of ParkInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkInvoiceSummaryResponseImplCopyWith<_$ParkInvoiceSummaryResponseImpl>
      get copyWith => __$$ParkInvoiceSummaryResponseImplCopyWithImpl<
          _$ParkInvoiceSummaryResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkInvoiceSummaryResponseImplToJson(
      this,
    );
  }
}

abstract class _ParkInvoiceSummaryResponse
    implements ParkInvoiceSummaryResponse {
  const factory _ParkInvoiceSummaryResponse(
          {@JsonKey(name: "data") final ParkInvoiceSummaryData? data,
          @JsonKey(name: "success") final bool? success}) =
      _$ParkInvoiceSummaryResponseImpl;

  factory _ParkInvoiceSummaryResponse.fromJson(Map<String, dynamic> json) =
      _$ParkInvoiceSummaryResponseImpl.fromJson;

  @override
  @JsonKey(name: "data")
  ParkInvoiceSummaryData? get data;
  @override
  @JsonKey(name: "success")
  bool? get success;

  /// Create a copy of ParkInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkInvoiceSummaryResponseImplCopyWith<_$ParkInvoiceSummaryResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ParkInvoiceSummaryData _$ParkInvoiceSummaryDataFromJson(
    Map<String, dynamic> json) {
  return _ParkInvoiceSummaryData.fromJson(json);
}

/// @nodoc
mixin _$ParkInvoiceSummaryData {
  @JsonKey(name: "total")
  int? get total => throw _privateConstructorUsedError;
  @JsonKey(name: "uncompleted")
  int? get uncompleted => throw _privateConstructorUsedError;
  @JsonKey(name: "completed")
  int? get completed => throw _privateConstructorUsedError;

  /// Serializes this ParkInvoiceSummaryData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkInvoiceSummaryDataCopyWith<ParkInvoiceSummaryData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkInvoiceSummaryDataCopyWith<$Res> {
  factory $ParkInvoiceSummaryDataCopyWith(ParkInvoiceSummaryData value,
          $Res Function(ParkInvoiceSummaryData) then) =
      _$ParkInvoiceSummaryDataCopyWithImpl<$Res, ParkInvoiceSummaryData>;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "uncompleted") int? uncompleted,
      @JsonKey(name: "completed") int? completed});
}

/// @nodoc
class _$ParkInvoiceSummaryDataCopyWithImpl<$Res,
        $Val extends ParkInvoiceSummaryData>
    implements $ParkInvoiceSummaryDataCopyWith<$Res> {
  _$ParkInvoiceSummaryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = freezed,
    Object? uncompleted = freezed,
    Object? completed = freezed,
  }) {
    return _then(_value.copyWith(
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      uncompleted: freezed == uncompleted
          ? _value.uncompleted
          : uncompleted // ignore: cast_nullable_to_non_nullable
              as int?,
      completed: freezed == completed
          ? _value.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParkInvoiceSummaryDataImplCopyWith<$Res>
    implements $ParkInvoiceSummaryDataCopyWith<$Res> {
  factory _$$ParkInvoiceSummaryDataImplCopyWith(
          _$ParkInvoiceSummaryDataImpl value,
          $Res Function(_$ParkInvoiceSummaryDataImpl) then) =
      __$$ParkInvoiceSummaryDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "uncompleted") int? uncompleted,
      @JsonKey(name: "completed") int? completed});
}

/// @nodoc
class __$$ParkInvoiceSummaryDataImplCopyWithImpl<$Res>
    extends _$ParkInvoiceSummaryDataCopyWithImpl<$Res,
        _$ParkInvoiceSummaryDataImpl>
    implements _$$ParkInvoiceSummaryDataImplCopyWith<$Res> {
  __$$ParkInvoiceSummaryDataImplCopyWithImpl(
      _$ParkInvoiceSummaryDataImpl _value,
      $Res Function(_$ParkInvoiceSummaryDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParkInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = freezed,
    Object? uncompleted = freezed,
    Object? completed = freezed,
  }) {
    return _then(_$ParkInvoiceSummaryDataImpl(
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      uncompleted: freezed == uncompleted
          ? _value.uncompleted
          : uncompleted // ignore: cast_nullable_to_non_nullable
              as int?,
      completed: freezed == completed
          ? _value.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkInvoiceSummaryDataImpl implements _ParkInvoiceSummaryData {
  const _$ParkInvoiceSummaryDataImpl(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "uncompleted") this.uncompleted,
      @JsonKey(name: "completed") this.completed});

  factory _$ParkInvoiceSummaryDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkInvoiceSummaryDataImplFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "uncompleted")
  final int? uncompleted;
  @override
  @JsonKey(name: "completed")
  final int? completed;

  @override
  String toString() {
    return 'ParkInvoiceSummaryData(total: $total, uncompleted: $uncompleted, completed: $completed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkInvoiceSummaryDataImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.uncompleted, uncompleted) ||
                other.uncompleted == uncompleted) &&
            (identical(other.completed, completed) ||
                other.completed == completed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, uncompleted, completed);

  /// Create a copy of ParkInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkInvoiceSummaryDataImplCopyWith<_$ParkInvoiceSummaryDataImpl>
      get copyWith => __$$ParkInvoiceSummaryDataImplCopyWithImpl<
          _$ParkInvoiceSummaryDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkInvoiceSummaryDataImplToJson(
      this,
    );
  }
}

abstract class _ParkInvoiceSummaryData implements ParkInvoiceSummaryData {
  const factory _ParkInvoiceSummaryData(
          {@JsonKey(name: "total") final int? total,
          @JsonKey(name: "uncompleted") final int? uncompleted,
          @JsonKey(name: "completed") final int? completed}) =
      _$ParkInvoiceSummaryDataImpl;

  factory _ParkInvoiceSummaryData.fromJson(Map<String, dynamic> json) =
      _$ParkInvoiceSummaryDataImpl.fromJson;

  @override
  @JsonKey(name: "total")
  int? get total;
  @override
  @JsonKey(name: "uncompleted")
  int? get uncompleted;
  @override
  @JsonKey(name: "completed")
  int? get completed;

  /// Create a copy of ParkInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkInvoiceSummaryDataImplCopyWith<_$ParkInvoiceSummaryDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
