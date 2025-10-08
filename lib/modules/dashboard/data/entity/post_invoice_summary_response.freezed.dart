// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_invoice_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PostInvoiceSummaryResponse _$PostInvoiceSummaryResponseFromJson(
    Map<String, dynamic> json) {
  return _PostInvoiceSummaryResponse.fromJson(json);
}

/// @nodoc
mixin _$PostInvoiceSummaryResponse {
  @JsonKey(name: "data")
  PostInvoiceSummaryData? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this PostInvoiceSummaryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostInvoiceSummaryResponseCopyWith<PostInvoiceSummaryResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostInvoiceSummaryResponseCopyWith<$Res> {
  factory $PostInvoiceSummaryResponseCopyWith(PostInvoiceSummaryResponse value,
          $Res Function(PostInvoiceSummaryResponse) then) =
      _$PostInvoiceSummaryResponseCopyWithImpl<$Res,
          PostInvoiceSummaryResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") PostInvoiceSummaryData? data,
      @JsonKey(name: "success") bool? success});

  $PostInvoiceSummaryDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$PostInvoiceSummaryResponseCopyWithImpl<$Res,
        $Val extends PostInvoiceSummaryResponse>
    implements $PostInvoiceSummaryResponseCopyWith<$Res> {
  _$PostInvoiceSummaryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostInvoiceSummaryResponse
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
              as PostInvoiceSummaryData?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of PostInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PostInvoiceSummaryDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $PostInvoiceSummaryDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PostInvoiceSummaryResponseImplCopyWith<$Res>
    implements $PostInvoiceSummaryResponseCopyWith<$Res> {
  factory _$$PostInvoiceSummaryResponseImplCopyWith(
          _$PostInvoiceSummaryResponseImpl value,
          $Res Function(_$PostInvoiceSummaryResponseImpl) then) =
      __$$PostInvoiceSummaryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") PostInvoiceSummaryData? data,
      @JsonKey(name: "success") bool? success});

  @override
  $PostInvoiceSummaryDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$PostInvoiceSummaryResponseImplCopyWithImpl<$Res>
    extends _$PostInvoiceSummaryResponseCopyWithImpl<$Res,
        _$PostInvoiceSummaryResponseImpl>
    implements _$$PostInvoiceSummaryResponseImplCopyWith<$Res> {
  __$$PostInvoiceSummaryResponseImplCopyWithImpl(
      _$PostInvoiceSummaryResponseImpl _value,
      $Res Function(_$PostInvoiceSummaryResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$PostInvoiceSummaryResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PostInvoiceSummaryData?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PostInvoiceSummaryResponseImpl implements _PostInvoiceSummaryResponse {
  const _$PostInvoiceSummaryResponseImpl(
      {@JsonKey(name: "data") this.data,
      @JsonKey(name: "success") this.success});

  factory _$PostInvoiceSummaryResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PostInvoiceSummaryResponseImplFromJson(json);

  @override
  @JsonKey(name: "data")
  final PostInvoiceSummaryData? data;
  @override
  @JsonKey(name: "success")
  final bool? success;

  @override
  String toString() {
    return 'PostInvoiceSummaryResponse(data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostInvoiceSummaryResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data, success);

  /// Create a copy of PostInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostInvoiceSummaryResponseImplCopyWith<_$PostInvoiceSummaryResponseImpl>
      get copyWith => __$$PostInvoiceSummaryResponseImplCopyWithImpl<
          _$PostInvoiceSummaryResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostInvoiceSummaryResponseImplToJson(
      this,
    );
  }
}

abstract class _PostInvoiceSummaryResponse
    implements PostInvoiceSummaryResponse {
  const factory _PostInvoiceSummaryResponse(
          {@JsonKey(name: "data") final PostInvoiceSummaryData? data,
          @JsonKey(name: "success") final bool? success}) =
      _$PostInvoiceSummaryResponseImpl;

  factory _PostInvoiceSummaryResponse.fromJson(Map<String, dynamic> json) =
      _$PostInvoiceSummaryResponseImpl.fromJson;

  @override
  @JsonKey(name: "data")
  PostInvoiceSummaryData? get data;
  @override
  @JsonKey(name: "success")
  bool? get success;

  /// Create a copy of PostInvoiceSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostInvoiceSummaryResponseImplCopyWith<_$PostInvoiceSummaryResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PostInvoiceSummaryData _$PostInvoiceSummaryDataFromJson(
    Map<String, dynamic> json) {
  return _PostInvoiceSummaryData.fromJson(json);
}

/// @nodoc
mixin _$PostInvoiceSummaryData {
  @JsonKey(name: "total")
  int? get total => throw _privateConstructorUsedError;
  @JsonKey(name: "uncompleted")
  int? get uncompleted => throw _privateConstructorUsedError;
  @JsonKey(name: "completed")
  int? get completed => throw _privateConstructorUsedError;

  /// Serializes this PostInvoiceSummaryData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostInvoiceSummaryDataCopyWith<PostInvoiceSummaryData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostInvoiceSummaryDataCopyWith<$Res> {
  factory $PostInvoiceSummaryDataCopyWith(PostInvoiceSummaryData value,
          $Res Function(PostInvoiceSummaryData) then) =
      _$PostInvoiceSummaryDataCopyWithImpl<$Res, PostInvoiceSummaryData>;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "uncompleted") int? uncompleted,
      @JsonKey(name: "completed") int? completed});
}

/// @nodoc
class _$PostInvoiceSummaryDataCopyWithImpl<$Res,
        $Val extends PostInvoiceSummaryData>
    implements $PostInvoiceSummaryDataCopyWith<$Res> {
  _$PostInvoiceSummaryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostInvoiceSummaryData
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
abstract class _$$PostInvoiceSummaryDataImplCopyWith<$Res>
    implements $PostInvoiceSummaryDataCopyWith<$Res> {
  factory _$$PostInvoiceSummaryDataImplCopyWith(
          _$PostInvoiceSummaryDataImpl value,
          $Res Function(_$PostInvoiceSummaryDataImpl) then) =
      __$$PostInvoiceSummaryDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "uncompleted") int? uncompleted,
      @JsonKey(name: "completed") int? completed});
}

/// @nodoc
class __$$PostInvoiceSummaryDataImplCopyWithImpl<$Res>
    extends _$PostInvoiceSummaryDataCopyWithImpl<$Res,
        _$PostInvoiceSummaryDataImpl>
    implements _$$PostInvoiceSummaryDataImplCopyWith<$Res> {
  __$$PostInvoiceSummaryDataImplCopyWithImpl(
      _$PostInvoiceSummaryDataImpl _value,
      $Res Function(_$PostInvoiceSummaryDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = freezed,
    Object? uncompleted = freezed,
    Object? completed = freezed,
  }) {
    return _then(_$PostInvoiceSummaryDataImpl(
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
class _$PostInvoiceSummaryDataImpl implements _PostInvoiceSummaryData {
  const _$PostInvoiceSummaryDataImpl(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "uncompleted") this.uncompleted,
      @JsonKey(name: "completed") this.completed});

  factory _$PostInvoiceSummaryDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostInvoiceSummaryDataImplFromJson(json);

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
    return 'PostInvoiceSummaryData(total: $total, uncompleted: $uncompleted, completed: $completed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostInvoiceSummaryDataImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.uncompleted, uncompleted) ||
                other.uncompleted == uncompleted) &&
            (identical(other.completed, completed) ||
                other.completed == completed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, uncompleted, completed);

  /// Create a copy of PostInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostInvoiceSummaryDataImplCopyWith<_$PostInvoiceSummaryDataImpl>
      get copyWith => __$$PostInvoiceSummaryDataImplCopyWithImpl<
          _$PostInvoiceSummaryDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostInvoiceSummaryDataImplToJson(
      this,
    );
  }
}

abstract class _PostInvoiceSummaryData implements PostInvoiceSummaryData {
  const factory _PostInvoiceSummaryData(
          {@JsonKey(name: "total") final int? total,
          @JsonKey(name: "uncompleted") final int? uncompleted,
          @JsonKey(name: "completed") final int? completed}) =
      _$PostInvoiceSummaryDataImpl;

  factory _PostInvoiceSummaryData.fromJson(Map<String, dynamic> json) =
      _$PostInvoiceSummaryDataImpl.fromJson;

  @override
  @JsonKey(name: "total")
  int? get total;
  @override
  @JsonKey(name: "uncompleted")
  int? get uncompleted;
  @override
  @JsonKey(name: "completed")
  int? get completed;

  /// Create a copy of PostInvoiceSummaryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostInvoiceSummaryDataImplCopyWith<_$PostInvoiceSummaryDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
