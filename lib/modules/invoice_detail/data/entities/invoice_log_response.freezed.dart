// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_log_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceLogResponse _$InvoiceLogResponseFromJson(Map<String, dynamic> json) {
  return _InvoiceLogResponse.fromJson(json);
}

/// @nodoc
mixin _$InvoiceLogResponse {
  @JsonKey(name: 'last_updated_at')
  String? get lastUpdatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  List<InvoiceLogItemEntity>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: 'success')
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this InvoiceLogResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceLogResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceLogResponseCopyWith<InvoiceLogResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceLogResponseCopyWith<$Res> {
  factory $InvoiceLogResponseCopyWith(
          InvoiceLogResponse value, $Res Function(InvoiceLogResponse) then) =
      _$InvoiceLogResponseCopyWithImpl<$Res, InvoiceLogResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'last_updated_at') String? lastUpdatedAt,
      @JsonKey(name: 'data') List<InvoiceLogItemEntity>? data,
      @JsonKey(name: 'success') bool? success});
}

/// @nodoc
class _$InvoiceLogResponseCopyWithImpl<$Res, $Val extends InvoiceLogResponse>
    implements $InvoiceLogResponseCopyWith<$Res> {
  _$InvoiceLogResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceLogResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastUpdatedAt = freezed,
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_value.copyWith(
      lastUpdatedAt: freezed == lastUpdatedAt
          ? _value.lastUpdatedAt
          : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<InvoiceLogItemEntity>?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceLogResponseImplCopyWith<$Res>
    implements $InvoiceLogResponseCopyWith<$Res> {
  factory _$$InvoiceLogResponseImplCopyWith(_$InvoiceLogResponseImpl value,
          $Res Function(_$InvoiceLogResponseImpl) then) =
      __$$InvoiceLogResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'last_updated_at') String? lastUpdatedAt,
      @JsonKey(name: 'data') List<InvoiceLogItemEntity>? data,
      @JsonKey(name: 'success') bool? success});
}

/// @nodoc
class __$$InvoiceLogResponseImplCopyWithImpl<$Res>
    extends _$InvoiceLogResponseCopyWithImpl<$Res, _$InvoiceLogResponseImpl>
    implements _$$InvoiceLogResponseImplCopyWith<$Res> {
  __$$InvoiceLogResponseImplCopyWithImpl(_$InvoiceLogResponseImpl _value,
      $Res Function(_$InvoiceLogResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceLogResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastUpdatedAt = freezed,
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$InvoiceLogResponseImpl(
      lastUpdatedAt: freezed == lastUpdatedAt
          ? _value.lastUpdatedAt
          : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<InvoiceLogItemEntity>?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceLogResponseImpl implements _InvoiceLogResponse {
  const _$InvoiceLogResponseImpl(
      {@JsonKey(name: 'last_updated_at') this.lastUpdatedAt,
      @JsonKey(name: 'data') final List<InvoiceLogItemEntity>? data,
      @JsonKey(name: 'success') this.success})
      : _data = data;

  factory _$InvoiceLogResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceLogResponseImplFromJson(json);

  @override
  @JsonKey(name: 'last_updated_at')
  final String? lastUpdatedAt;
  final List<InvoiceLogItemEntity>? _data;
  @override
  @JsonKey(name: 'data')
  List<InvoiceLogItemEntity>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'success')
  final bool? success;

  @override
  String toString() {
    return 'InvoiceLogResponse(lastUpdatedAt: $lastUpdatedAt, data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceLogResponseImpl &&
            (identical(other.lastUpdatedAt, lastUpdatedAt) ||
                other.lastUpdatedAt == lastUpdatedAt) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lastUpdatedAt,
      const DeepCollectionEquality().hash(_data), success);

  /// Create a copy of InvoiceLogResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceLogResponseImplCopyWith<_$InvoiceLogResponseImpl> get copyWith =>
      __$$InvoiceLogResponseImplCopyWithImpl<_$InvoiceLogResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceLogResponseImplToJson(
      this,
    );
  }
}

abstract class _InvoiceLogResponse implements InvoiceLogResponse {
  const factory _InvoiceLogResponse(
          {@JsonKey(name: 'last_updated_at') final String? lastUpdatedAt,
          @JsonKey(name: 'data') final List<InvoiceLogItemEntity>? data,
          @JsonKey(name: 'success') final bool? success}) =
      _$InvoiceLogResponseImpl;

  factory _InvoiceLogResponse.fromJson(Map<String, dynamic> json) =
      _$InvoiceLogResponseImpl.fromJson;

  @override
  @JsonKey(name: 'last_updated_at')
  String? get lastUpdatedAt;
  @override
  @JsonKey(name: 'data')
  List<InvoiceLogItemEntity>? get data;
  @override
  @JsonKey(name: 'success')
  bool? get success;

  /// Create a copy of InvoiceLogResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceLogResponseImplCopyWith<_$InvoiceLogResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InvoiceLogItemEntity _$InvoiceLogItemEntityFromJson(Map<String, dynamic> json) {
  return _InvoiceLogItemEntity.fromJson(json);
}

/// @nodoc
mixin _$InvoiceLogItemEntity {
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'message_tgl')
  String? get messageTgl => throw _privateConstructorUsedError;
  @JsonKey(name: 'message_by')
  String? get messageBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama')
  String? get nama => throw _privateConstructorUsedError;
  @JsonKey(name: 'tipe_sub_modul')
  String? get tipeSubModul => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  int? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'tipe_activity')
  String? get tipeActivity => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal')
  String? get tanggal => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_tipe_activity')
  String? get statusTipeActivity => throw _privateConstructorUsedError;

  /// Serializes this InvoiceLogItemEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceLogItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceLogItemEntityCopyWith<InvoiceLogItemEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceLogItemEntityCopyWith<$Res> {
  factory $InvoiceLogItemEntityCopyWith(InvoiceLogItemEntity value,
          $Res Function(InvoiceLogItemEntity) then) =
      _$InvoiceLogItemEntityCopyWithImpl<$Res, InvoiceLogItemEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'message') String? message,
      @JsonKey(name: 'message_tgl') String? messageTgl,
      @JsonKey(name: 'message_by') String? messageBy,
      @JsonKey(name: 'nama') String? nama,
      @JsonKey(name: 'tipe_sub_modul') String? tipeSubModul,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'tipe_activity') String? tipeActivity,
      @JsonKey(name: 'tanggal') String? tanggal,
      @JsonKey(name: 'status_tipe_activity') String? statusTipeActivity});
}

/// @nodoc
class _$InvoiceLogItemEntityCopyWithImpl<$Res,
        $Val extends InvoiceLogItemEntity>
    implements $InvoiceLogItemEntityCopyWith<$Res> {
  _$InvoiceLogItemEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceLogItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? message = freezed,
    Object? messageTgl = freezed,
    Object? messageBy = freezed,
    Object? nama = freezed,
    Object? tipeSubModul = freezed,
    Object? status = freezed,
    Object? tipeActivity = freezed,
    Object? tanggal = freezed,
    Object? statusTipeActivity = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      messageTgl: freezed == messageTgl
          ? _value.messageTgl
          : messageTgl // ignore: cast_nullable_to_non_nullable
              as String?,
      messageBy: freezed == messageBy
          ? _value.messageBy
          : messageBy // ignore: cast_nullable_to_non_nullable
              as String?,
      nama: freezed == nama
          ? _value.nama
          : nama // ignore: cast_nullable_to_non_nullable
              as String?,
      tipeSubModul: freezed == tipeSubModul
          ? _value.tipeSubModul
          : tipeSubModul // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      tipeActivity: freezed == tipeActivity
          ? _value.tipeActivity
          : tipeActivity // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggal: freezed == tanggal
          ? _value.tanggal
          : tanggal // ignore: cast_nullable_to_non_nullable
              as String?,
      statusTipeActivity: freezed == statusTipeActivity
          ? _value.statusTipeActivity
          : statusTipeActivity // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceLogItemEntityImplCopyWith<$Res>
    implements $InvoiceLogItemEntityCopyWith<$Res> {
  factory _$$InvoiceLogItemEntityImplCopyWith(_$InvoiceLogItemEntityImpl value,
          $Res Function(_$InvoiceLogItemEntityImpl) then) =
      __$$InvoiceLogItemEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'message') String? message,
      @JsonKey(name: 'message_tgl') String? messageTgl,
      @JsonKey(name: 'message_by') String? messageBy,
      @JsonKey(name: 'nama') String? nama,
      @JsonKey(name: 'tipe_sub_modul') String? tipeSubModul,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'tipe_activity') String? tipeActivity,
      @JsonKey(name: 'tanggal') String? tanggal,
      @JsonKey(name: 'status_tipe_activity') String? statusTipeActivity});
}

/// @nodoc
class __$$InvoiceLogItemEntityImplCopyWithImpl<$Res>
    extends _$InvoiceLogItemEntityCopyWithImpl<$Res, _$InvoiceLogItemEntityImpl>
    implements _$$InvoiceLogItemEntityImplCopyWith<$Res> {
  __$$InvoiceLogItemEntityImplCopyWithImpl(_$InvoiceLogItemEntityImpl _value,
      $Res Function(_$InvoiceLogItemEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceLogItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? message = freezed,
    Object? messageTgl = freezed,
    Object? messageBy = freezed,
    Object? nama = freezed,
    Object? tipeSubModul = freezed,
    Object? status = freezed,
    Object? tipeActivity = freezed,
    Object? tanggal = freezed,
    Object? statusTipeActivity = freezed,
  }) {
    return _then(_$InvoiceLogItemEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      messageTgl: freezed == messageTgl
          ? _value.messageTgl
          : messageTgl // ignore: cast_nullable_to_non_nullable
              as String?,
      messageBy: freezed == messageBy
          ? _value.messageBy
          : messageBy // ignore: cast_nullable_to_non_nullable
              as String?,
      nama: freezed == nama
          ? _value.nama
          : nama // ignore: cast_nullable_to_non_nullable
              as String?,
      tipeSubModul: freezed == tipeSubModul
          ? _value.tipeSubModul
          : tipeSubModul // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      tipeActivity: freezed == tipeActivity
          ? _value.tipeActivity
          : tipeActivity // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggal: freezed == tanggal
          ? _value.tanggal
          : tanggal // ignore: cast_nullable_to_non_nullable
              as String?,
      statusTipeActivity: freezed == statusTipeActivity
          ? _value.statusTipeActivity
          : statusTipeActivity // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceLogItemEntityImpl implements _InvoiceLogItemEntity {
  const _$InvoiceLogItemEntityImpl(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'message') this.message,
      @JsonKey(name: 'message_tgl') this.messageTgl,
      @JsonKey(name: 'message_by') this.messageBy,
      @JsonKey(name: 'nama') this.nama,
      @JsonKey(name: 'tipe_sub_modul') this.tipeSubModul,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'tipe_activity') this.tipeActivity,
      @JsonKey(name: 'tanggal') this.tanggal,
      @JsonKey(name: 'status_tipe_activity') this.statusTipeActivity});

  factory _$InvoiceLogItemEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceLogItemEntityImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'message')
  final String? message;
  @override
  @JsonKey(name: 'message_tgl')
  final String? messageTgl;
  @override
  @JsonKey(name: 'message_by')
  final String? messageBy;
  @override
  @JsonKey(name: 'nama')
  final String? nama;
  @override
  @JsonKey(name: 'tipe_sub_modul')
  final String? tipeSubModul;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'tipe_activity')
  final String? tipeActivity;
  @override
  @JsonKey(name: 'tanggal')
  final String? tanggal;
  @override
  @JsonKey(name: 'status_tipe_activity')
  final String? statusTipeActivity;

  @override
  String toString() {
    return 'InvoiceLogItemEntity(id: $id, message: $message, messageTgl: $messageTgl, messageBy: $messageBy, nama: $nama, tipeSubModul: $tipeSubModul, status: $status, tipeActivity: $tipeActivity, tanggal: $tanggal, statusTipeActivity: $statusTipeActivity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceLogItemEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.messageTgl, messageTgl) ||
                other.messageTgl == messageTgl) &&
            (identical(other.messageBy, messageBy) ||
                other.messageBy == messageBy) &&
            (identical(other.nama, nama) || other.nama == nama) &&
            (identical(other.tipeSubModul, tipeSubModul) ||
                other.tipeSubModul == tipeSubModul) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.tipeActivity, tipeActivity) ||
                other.tipeActivity == tipeActivity) &&
            (identical(other.tanggal, tanggal) || other.tanggal == tanggal) &&
            (identical(other.statusTipeActivity, statusTipeActivity) ||
                other.statusTipeActivity == statusTipeActivity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      message,
      messageTgl,
      messageBy,
      nama,
      tipeSubModul,
      status,
      tipeActivity,
      tanggal,
      statusTipeActivity);

  /// Create a copy of InvoiceLogItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceLogItemEntityImplCopyWith<_$InvoiceLogItemEntityImpl>
      get copyWith =>
          __$$InvoiceLogItemEntityImplCopyWithImpl<_$InvoiceLogItemEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceLogItemEntityImplToJson(
      this,
    );
  }
}

abstract class _InvoiceLogItemEntity implements InvoiceLogItemEntity {
  const factory _InvoiceLogItemEntity(
      {@JsonKey(name: 'id') final int? id,
      @JsonKey(name: 'message') final String? message,
      @JsonKey(name: 'message_tgl') final String? messageTgl,
      @JsonKey(name: 'message_by') final String? messageBy,
      @JsonKey(name: 'nama') final String? nama,
      @JsonKey(name: 'tipe_sub_modul') final String? tipeSubModul,
      @JsonKey(name: 'status') final int? status,
      @JsonKey(name: 'tipe_activity') final String? tipeActivity,
      @JsonKey(name: 'tanggal') final String? tanggal,
      @JsonKey(name: 'status_tipe_activity')
      final String? statusTipeActivity}) = _$InvoiceLogItemEntityImpl;

  factory _InvoiceLogItemEntity.fromJson(Map<String, dynamic> json) =
      _$InvoiceLogItemEntityImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'message')
  String? get message;
  @override
  @JsonKey(name: 'message_tgl')
  String? get messageTgl;
  @override
  @JsonKey(name: 'message_by')
  String? get messageBy;
  @override
  @JsonKey(name: 'nama')
  String? get nama;
  @override
  @JsonKey(name: 'tipe_sub_modul')
  String? get tipeSubModul;
  @override
  @JsonKey(name: 'status')
  int? get status;
  @override
  @JsonKey(name: 'tipe_activity')
  String? get tipeActivity;
  @override
  @JsonKey(name: 'tanggal')
  String? get tanggal;
  @override
  @JsonKey(name: 'status_tipe_activity')
  String? get statusTipeActivity;

  /// Create a copy of InvoiceLogItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceLogItemEntityImplCopyWith<_$InvoiceLogItemEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
