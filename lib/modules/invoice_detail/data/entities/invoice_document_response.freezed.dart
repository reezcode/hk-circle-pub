// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_document_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceDocumentResponse _$InvoiceDocumentResponseFromJson(
    Map<String, dynamic> json) {
  return _InvoiceDocumentResponse.fromJson(json);
}

/// @nodoc
mixin _$InvoiceDocumentResponse {
  @JsonKey(name: "data")
  List<DocumentResponse>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this InvoiceDocumentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceDocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceDocumentResponseCopyWith<InvoiceDocumentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceDocumentResponseCopyWith<$Res> {
  factory $InvoiceDocumentResponseCopyWith(InvoiceDocumentResponse value,
          $Res Function(InvoiceDocumentResponse) then) =
      _$InvoiceDocumentResponseCopyWithImpl<$Res, InvoiceDocumentResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") List<DocumentResponse>? data,
      @JsonKey(name: "success") bool? success});
}

/// @nodoc
class _$InvoiceDocumentResponseCopyWithImpl<$Res,
        $Val extends InvoiceDocumentResponse>
    implements $InvoiceDocumentResponseCopyWith<$Res> {
  _$InvoiceDocumentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceDocumentResponse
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
              as List<DocumentResponse>?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceDocumentResponseImplCopyWith<$Res>
    implements $InvoiceDocumentResponseCopyWith<$Res> {
  factory _$$InvoiceDocumentResponseImplCopyWith(
          _$InvoiceDocumentResponseImpl value,
          $Res Function(_$InvoiceDocumentResponseImpl) then) =
      __$$InvoiceDocumentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") List<DocumentResponse>? data,
      @JsonKey(name: "success") bool? success});
}

/// @nodoc
class __$$InvoiceDocumentResponseImplCopyWithImpl<$Res>
    extends _$InvoiceDocumentResponseCopyWithImpl<$Res,
        _$InvoiceDocumentResponseImpl>
    implements _$$InvoiceDocumentResponseImplCopyWith<$Res> {
  __$$InvoiceDocumentResponseImplCopyWithImpl(
      _$InvoiceDocumentResponseImpl _value,
      $Res Function(_$InvoiceDocumentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceDocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$InvoiceDocumentResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<DocumentResponse>?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceDocumentResponseImpl implements _InvoiceDocumentResponse {
  const _$InvoiceDocumentResponseImpl(
      {@JsonKey(name: "data") final List<DocumentResponse>? data,
      @JsonKey(name: "success") this.success})
      : _data = data;

  factory _$InvoiceDocumentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceDocumentResponseImplFromJson(json);

  final List<DocumentResponse>? _data;
  @override
  @JsonKey(name: "data")
  List<DocumentResponse>? get data {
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
    return 'InvoiceDocumentResponse(data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceDocumentResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), success);

  /// Create a copy of InvoiceDocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceDocumentResponseImplCopyWith<_$InvoiceDocumentResponseImpl>
      get copyWith => __$$InvoiceDocumentResponseImplCopyWithImpl<
          _$InvoiceDocumentResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceDocumentResponseImplToJson(
      this,
    );
  }
}

abstract class _InvoiceDocumentResponse implements InvoiceDocumentResponse {
  const factory _InvoiceDocumentResponse(
          {@JsonKey(name: "data") final List<DocumentResponse>? data,
          @JsonKey(name: "success") final bool? success}) =
      _$InvoiceDocumentResponseImpl;

  factory _InvoiceDocumentResponse.fromJson(Map<String, dynamic> json) =
      _$InvoiceDocumentResponseImpl.fromJson;

  @override
  @JsonKey(name: "data")
  List<DocumentResponse>? get data;
  @override
  @JsonKey(name: "success")
  bool? get success;

  /// Create a copy of InvoiceDocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceDocumentResponseImplCopyWith<_$InvoiceDocumentResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DocumentResponse _$DocumentResponseFromJson(Map<String, dynamic> json) {
  return _DocumentResponse.fromJson(json);
}

/// @nodoc
mixin _$DocumentResponse {
  @JsonKey(name: "nama")
  String? get nama => throw _privateConstructorUsedError;
  @JsonKey(name: "file")
  DocumentFileResponse? get file => throw _privateConstructorUsedError;
  @JsonKey(name: "ada")
  int? get ada => throw _privateConstructorUsedError;
  @JsonKey(name: "status_valid")
  int? get statusValid => throw _privateConstructorUsedError;
  @JsonKey(name: "marked_by_name")
  String? get markedByName => throw _privateConstructorUsedError;
  @JsonKey(name: "marked_at")
  DateTime? get markedAt => throw _privateConstructorUsedError;

  /// Serializes this DocumentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentResponseCopyWith<DocumentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentResponseCopyWith<$Res> {
  factory $DocumentResponseCopyWith(
          DocumentResponse value, $Res Function(DocumentResponse) then) =
      _$DocumentResponseCopyWithImpl<$Res, DocumentResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "nama") String? nama,
      @JsonKey(name: "file") DocumentFileResponse? file,
      @JsonKey(name: "ada") int? ada,
      @JsonKey(name: "status_valid") int? statusValid,
      @JsonKey(name: "marked_by_name") String? markedByName,
      @JsonKey(name: "marked_at") DateTime? markedAt});

  $DocumentFileResponseCopyWith<$Res>? get file;
}

/// @nodoc
class _$DocumentResponseCopyWithImpl<$Res, $Val extends DocumentResponse>
    implements $DocumentResponseCopyWith<$Res> {
  _$DocumentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nama = freezed,
    Object? file = freezed,
    Object? ada = freezed,
    Object? statusValid = freezed,
    Object? markedByName = freezed,
    Object? markedAt = freezed,
  }) {
    return _then(_value.copyWith(
      nama: freezed == nama
          ? _value.nama
          : nama // ignore: cast_nullable_to_non_nullable
              as String?,
      file: freezed == file
          ? _value.file
          : file // ignore: cast_nullable_to_non_nullable
              as DocumentFileResponse?,
      ada: freezed == ada
          ? _value.ada
          : ada // ignore: cast_nullable_to_non_nullable
              as int?,
      statusValid: freezed == statusValid
          ? _value.statusValid
          : statusValid // ignore: cast_nullable_to_non_nullable
              as int?,
      markedByName: freezed == markedByName
          ? _value.markedByName
          : markedByName // ignore: cast_nullable_to_non_nullable
              as String?,
      markedAt: freezed == markedAt
          ? _value.markedAt
          : markedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DocumentFileResponseCopyWith<$Res>? get file {
    if (_value.file == null) {
      return null;
    }

    return $DocumentFileResponseCopyWith<$Res>(_value.file!, (value) {
      return _then(_value.copyWith(file: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DocumentResponseImplCopyWith<$Res>
    implements $DocumentResponseCopyWith<$Res> {
  factory _$$DocumentResponseImplCopyWith(_$DocumentResponseImpl value,
          $Res Function(_$DocumentResponseImpl) then) =
      __$$DocumentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "nama") String? nama,
      @JsonKey(name: "file") DocumentFileResponse? file,
      @JsonKey(name: "ada") int? ada,
      @JsonKey(name: "status_valid") int? statusValid,
      @JsonKey(name: "marked_by_name") String? markedByName,
      @JsonKey(name: "marked_at") DateTime? markedAt});

  @override
  $DocumentFileResponseCopyWith<$Res>? get file;
}

/// @nodoc
class __$$DocumentResponseImplCopyWithImpl<$Res>
    extends _$DocumentResponseCopyWithImpl<$Res, _$DocumentResponseImpl>
    implements _$$DocumentResponseImplCopyWith<$Res> {
  __$$DocumentResponseImplCopyWithImpl(_$DocumentResponseImpl _value,
      $Res Function(_$DocumentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nama = freezed,
    Object? file = freezed,
    Object? ada = freezed,
    Object? statusValid = freezed,
    Object? markedByName = freezed,
    Object? markedAt = freezed,
  }) {
    return _then(_$DocumentResponseImpl(
      nama: freezed == nama
          ? _value.nama
          : nama // ignore: cast_nullable_to_non_nullable
              as String?,
      file: freezed == file
          ? _value.file
          : file // ignore: cast_nullable_to_non_nullable
              as DocumentFileResponse?,
      ada: freezed == ada
          ? _value.ada
          : ada // ignore: cast_nullable_to_non_nullable
              as int?,
      statusValid: freezed == statusValid
          ? _value.statusValid
          : statusValid // ignore: cast_nullable_to_non_nullable
              as int?,
      markedByName: freezed == markedByName
          ? _value.markedByName
          : markedByName // ignore: cast_nullable_to_non_nullable
              as String?,
      markedAt: freezed == markedAt
          ? _value.markedAt
          : markedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentResponseImpl implements _DocumentResponse {
  const _$DocumentResponseImpl(
      {@JsonKey(name: "nama") this.nama,
      @JsonKey(name: "file") this.file,
      @JsonKey(name: "ada") this.ada,
      @JsonKey(name: "status_valid") this.statusValid,
      @JsonKey(name: "marked_by_name") this.markedByName,
      @JsonKey(name: "marked_at") this.markedAt});

  factory _$DocumentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentResponseImplFromJson(json);

  @override
  @JsonKey(name: "nama")
  final String? nama;
  @override
  @JsonKey(name: "file")
  final DocumentFileResponse? file;
  @override
  @JsonKey(name: "ada")
  final int? ada;
  @override
  @JsonKey(name: "status_valid")
  final int? statusValid;
  @override
  @JsonKey(name: "marked_by_name")
  final String? markedByName;
  @override
  @JsonKey(name: "marked_at")
  final DateTime? markedAt;

  @override
  String toString() {
    return 'DocumentResponse(nama: $nama, file: $file, ada: $ada, statusValid: $statusValid, markedByName: $markedByName, markedAt: $markedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentResponseImpl &&
            (identical(other.nama, nama) || other.nama == nama) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.ada, ada) || other.ada == ada) &&
            (identical(other.statusValid, statusValid) ||
                other.statusValid == statusValid) &&
            (identical(other.markedByName, markedByName) ||
                other.markedByName == markedByName) &&
            (identical(other.markedAt, markedAt) ||
                other.markedAt == markedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, nama, file, ada, statusValid, markedByName, markedAt);

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentResponseImplCopyWith<_$DocumentResponseImpl> get copyWith =>
      __$$DocumentResponseImplCopyWithImpl<_$DocumentResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentResponseImplToJson(
      this,
    );
  }
}

abstract class _DocumentResponse implements DocumentResponse {
  const factory _DocumentResponse(
          {@JsonKey(name: "nama") final String? nama,
          @JsonKey(name: "file") final DocumentFileResponse? file,
          @JsonKey(name: "ada") final int? ada,
          @JsonKey(name: "status_valid") final int? statusValid,
          @JsonKey(name: "marked_by_name") final String? markedByName,
          @JsonKey(name: "marked_at") final DateTime? markedAt}) =
      _$DocumentResponseImpl;

  factory _DocumentResponse.fromJson(Map<String, dynamic> json) =
      _$DocumentResponseImpl.fromJson;

  @override
  @JsonKey(name: "nama")
  String? get nama;
  @override
  @JsonKey(name: "file")
  DocumentFileResponse? get file;
  @override
  @JsonKey(name: "ada")
  int? get ada;
  @override
  @JsonKey(name: "status_valid")
  int? get statusValid;
  @override
  @JsonKey(name: "marked_by_name")
  String? get markedByName;
  @override
  @JsonKey(name: "marked_at")
  DateTime? get markedAt;

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentResponseImplCopyWith<_$DocumentResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DocumentFileResponse _$DocumentFileResponseFromJson(Map<String, dynamic> json) {
  return _DocumentFileResponse.fromJson(json);
}

/// @nodoc
mixin _$DocumentFileResponse {
  @JsonKey(name: "ext")
  String? get ext => throw _privateConstructorUsedError;
  @JsonKey(name: "url")
  String? get url => throw _privateConstructorUsedError;
  @JsonKey(name: "filename")
  String? get filename => throw _privateConstructorUsedError;

  /// Serializes this DocumentFileResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentFileResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentFileResponseCopyWith<DocumentFileResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentFileResponseCopyWith<$Res> {
  factory $DocumentFileResponseCopyWith(DocumentFileResponse value,
          $Res Function(DocumentFileResponse) then) =
      _$DocumentFileResponseCopyWithImpl<$Res, DocumentFileResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "ext") String? ext,
      @JsonKey(name: "url") String? url,
      @JsonKey(name: "filename") String? filename});
}

/// @nodoc
class _$DocumentFileResponseCopyWithImpl<$Res,
        $Val extends DocumentFileResponse>
    implements $DocumentFileResponseCopyWith<$Res> {
  _$DocumentFileResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentFileResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ext = freezed,
    Object? url = freezed,
    Object? filename = freezed,
  }) {
    return _then(_value.copyWith(
      ext: freezed == ext
          ? _value.ext
          : ext // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      filename: freezed == filename
          ? _value.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DocumentFileResponseImplCopyWith<$Res>
    implements $DocumentFileResponseCopyWith<$Res> {
  factory _$$DocumentFileResponseImplCopyWith(_$DocumentFileResponseImpl value,
          $Res Function(_$DocumentFileResponseImpl) then) =
      __$$DocumentFileResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "ext") String? ext,
      @JsonKey(name: "url") String? url,
      @JsonKey(name: "filename") String? filename});
}

/// @nodoc
class __$$DocumentFileResponseImplCopyWithImpl<$Res>
    extends _$DocumentFileResponseCopyWithImpl<$Res, _$DocumentFileResponseImpl>
    implements _$$DocumentFileResponseImplCopyWith<$Res> {
  __$$DocumentFileResponseImplCopyWithImpl(_$DocumentFileResponseImpl _value,
      $Res Function(_$DocumentFileResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DocumentFileResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ext = freezed,
    Object? url = freezed,
    Object? filename = freezed,
  }) {
    return _then(_$DocumentFileResponseImpl(
      ext: freezed == ext
          ? _value.ext
          : ext // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      filename: freezed == filename
          ? _value.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentFileResponseImpl implements _DocumentFileResponse {
  const _$DocumentFileResponseImpl(
      {@JsonKey(name: "ext") this.ext,
      @JsonKey(name: "url") this.url,
      @JsonKey(name: "filename") this.filename});

  factory _$DocumentFileResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentFileResponseImplFromJson(json);

  @override
  @JsonKey(name: "ext")
  final String? ext;
  @override
  @JsonKey(name: "url")
  final String? url;
  @override
  @JsonKey(name: "filename")
  final String? filename;

  @override
  String toString() {
    return 'DocumentFileResponse(ext: $ext, url: $url, filename: $filename)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentFileResponseImpl &&
            (identical(other.ext, ext) || other.ext == ext) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.filename, filename) ||
                other.filename == filename));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ext, url, filename);

  /// Create a copy of DocumentFileResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentFileResponseImplCopyWith<_$DocumentFileResponseImpl>
      get copyWith =>
          __$$DocumentFileResponseImplCopyWithImpl<_$DocumentFileResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentFileResponseImplToJson(
      this,
    );
  }
}

abstract class _DocumentFileResponse implements DocumentFileResponse {
  const factory _DocumentFileResponse(
          {@JsonKey(name: "ext") final String? ext,
          @JsonKey(name: "url") final String? url,
          @JsonKey(name: "filename") final String? filename}) =
      _$DocumentFileResponseImpl;

  factory _DocumentFileResponse.fromJson(Map<String, dynamic> json) =
      _$DocumentFileResponseImpl.fromJson;

  @override
  @JsonKey(name: "ext")
  String? get ext;
  @override
  @JsonKey(name: "url")
  String? get url;
  @override
  @JsonKey(name: "filename")
  String? get filename;

  /// Create a copy of DocumentFileResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentFileResponseImplCopyWith<_$DocumentFileResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
