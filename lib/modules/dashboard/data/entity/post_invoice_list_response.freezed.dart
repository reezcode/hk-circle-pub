// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_invoice_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PostInvoiceListResponse _$PostInvoiceListResponseFromJson(
    Map<String, dynamic> json) {
  return _PostInvoiceListResponse.fromJson(json);
}

/// @nodoc
mixin _$PostInvoiceListResponse {
  @JsonKey(name: 'data')
  List<PostInvoiceItemResponse>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: 'total')
  int? get total => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalPage')
  int? get totalPage => throw _privateConstructorUsedError;
  @JsonKey(name: 'success')
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this PostInvoiceListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostInvoiceListResponseCopyWith<PostInvoiceListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostInvoiceListResponseCopyWith<$Res> {
  factory $PostInvoiceListResponseCopyWith(PostInvoiceListResponse value,
          $Res Function(PostInvoiceListResponse) then) =
      _$PostInvoiceListResponseCopyWithImpl<$Res, PostInvoiceListResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'data') List<PostInvoiceItemResponse>? data,
      @JsonKey(name: 'total') int? total,
      @JsonKey(name: 'totalPage') int? totalPage,
      @JsonKey(name: 'success') bool? success});
}

/// @nodoc
class _$PostInvoiceListResponseCopyWithImpl<$Res,
        $Val extends PostInvoiceListResponse>
    implements $PostInvoiceListResponseCopyWith<$Res> {
  _$PostInvoiceListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? total = freezed,
    Object? totalPage = freezed,
    Object? success = freezed,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PostInvoiceItemResponse>?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as int?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostInvoiceListResponseImplCopyWith<$Res>
    implements $PostInvoiceListResponseCopyWith<$Res> {
  factory _$$PostInvoiceListResponseImplCopyWith(
          _$PostInvoiceListResponseImpl value,
          $Res Function(_$PostInvoiceListResponseImpl) then) =
      __$$PostInvoiceListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'data') List<PostInvoiceItemResponse>? data,
      @JsonKey(name: 'total') int? total,
      @JsonKey(name: 'totalPage') int? totalPage,
      @JsonKey(name: 'success') bool? success});
}

/// @nodoc
class __$$PostInvoiceListResponseImplCopyWithImpl<$Res>
    extends _$PostInvoiceListResponseCopyWithImpl<$Res,
        _$PostInvoiceListResponseImpl>
    implements _$$PostInvoiceListResponseImplCopyWith<$Res> {
  __$$PostInvoiceListResponseImplCopyWithImpl(
      _$PostInvoiceListResponseImpl _value,
      $Res Function(_$PostInvoiceListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? total = freezed,
    Object? totalPage = freezed,
    Object? success = freezed,
  }) {
    return _then(_$PostInvoiceListResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PostInvoiceItemResponse>?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as int?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PostInvoiceListResponseImpl implements _PostInvoiceListResponse {
  const _$PostInvoiceListResponseImpl(
      {@JsonKey(name: 'data') final List<PostInvoiceItemResponse>? data,
      @JsonKey(name: 'total') this.total,
      @JsonKey(name: 'totalPage') this.totalPage,
      @JsonKey(name: 'success') this.success})
      : _data = data;

  factory _$PostInvoiceListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostInvoiceListResponseImplFromJson(json);

  final List<PostInvoiceItemResponse>? _data;
  @override
  @JsonKey(name: 'data')
  List<PostInvoiceItemResponse>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'total')
  final int? total;
  @override
  @JsonKey(name: 'totalPage')
  final int? totalPage;
  @override
  @JsonKey(name: 'success')
  final bool? success;

  @override
  String toString() {
    return 'PostInvoiceListResponse(data: $data, total: $total, totalPage: $totalPage, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostInvoiceListResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalPage, totalPage) ||
                other.totalPage == totalPage) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_data), total, totalPage, success);

  /// Create a copy of PostInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostInvoiceListResponseImplCopyWith<_$PostInvoiceListResponseImpl>
      get copyWith => __$$PostInvoiceListResponseImplCopyWithImpl<
          _$PostInvoiceListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostInvoiceListResponseImplToJson(
      this,
    );
  }
}

abstract class _PostInvoiceListResponse implements PostInvoiceListResponse {
  const factory _PostInvoiceListResponse(
          {@JsonKey(name: 'data') final List<PostInvoiceItemResponse>? data,
          @JsonKey(name: 'total') final int? total,
          @JsonKey(name: 'totalPage') final int? totalPage,
          @JsonKey(name: 'success') final bool? success}) =
      _$PostInvoiceListResponseImpl;

  factory _PostInvoiceListResponse.fromJson(Map<String, dynamic> json) =
      _$PostInvoiceListResponseImpl.fromJson;

  @override
  @JsonKey(name: 'data')
  List<PostInvoiceItemResponse>? get data;
  @override
  @JsonKey(name: 'total')
  int? get total;
  @override
  @JsonKey(name: 'totalPage')
  int? get totalPage;
  @override
  @JsonKey(name: 'success')
  bool? get success;

  /// Create a copy of PostInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostInvoiceListResponseImplCopyWith<_$PostInvoiceListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PostInvoiceItemResponse _$PostInvoiceItemResponseFromJson(
    Map<String, dynamic> json) {
  return _PostInvoiceItemResponse.fromJson(json);
}

/// @nodoc
mixin _$PostInvoiceItemResponse {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "status_input")
  int? get statusInput => throw _privateConstructorUsedError;
  @JsonKey(name: "jenis_kontrak")
  String? get jenisKontrak => throw _privateConstructorUsedError;
  @JsonKey(name: "divisi_user")
  String? get divisiUser => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_divisi")
  String? get namaDivisi => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_proyek")
  dynamic get namaProyek => throw _privateConstructorUsedError;
  @JsonKey(name: "divisi_kode")
  String? get divisiKode => throw _privateConstructorUsedError;
  @JsonKey(name: "no_bap")
  String? get noBap => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_perusahaan")
  String? get namaPerusahaan => throw _privateConstructorUsedError;
  @JsonKey(name: "id_pengendalian_subkon")
  int? get idPengendalianSubkon => throw _privateConstructorUsedError;
  @JsonKey(name: "status_post_invoice")
  String? get statusPostInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: "label_post_invoice")
  String? get labelPostInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: "can_verify")
  bool? get canVerify => throw _privateConstructorUsedError;
  @JsonKey(name: "nilai")
  int? get nilai => throw _privateConstructorUsedError;
  @JsonKey(name: "milestones")
  List<PostInvoiceMilestoneResponse>? get milestones =>
      throw _privateConstructorUsedError;

  /// Serializes this PostInvoiceItemResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostInvoiceItemResponseCopyWith<PostInvoiceItemResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostInvoiceItemResponseCopyWith<$Res> {
  factory $PostInvoiceItemResponseCopyWith(PostInvoiceItemResponse value,
          $Res Function(PostInvoiceItemResponse) then) =
      _$PostInvoiceItemResponseCopyWithImpl<$Res, PostInvoiceItemResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "status_input") int? statusInput,
      @JsonKey(name: "jenis_kontrak") String? jenisKontrak,
      @JsonKey(name: "divisi_user") String? divisiUser,
      @JsonKey(name: "nama_divisi") String? namaDivisi,
      @JsonKey(name: "nama_proyek") dynamic namaProyek,
      @JsonKey(name: "divisi_kode") String? divisiKode,
      @JsonKey(name: "no_bap") String? noBap,
      @JsonKey(name: "nama_perusahaan") String? namaPerusahaan,
      @JsonKey(name: "id_pengendalian_subkon") int? idPengendalianSubkon,
      @JsonKey(name: "status_post_invoice") String? statusPostInvoice,
      @JsonKey(name: "label_post_invoice") String? labelPostInvoice,
      @JsonKey(name: "can_verify") bool? canVerify,
      @JsonKey(name: "nilai") int? nilai,
      @JsonKey(name: "milestones")
      List<PostInvoiceMilestoneResponse>? milestones});
}

/// @nodoc
class _$PostInvoiceItemResponseCopyWithImpl<$Res,
        $Val extends PostInvoiceItemResponse>
    implements $PostInvoiceItemResponseCopyWith<$Res> {
  _$PostInvoiceItemResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? statusInput = freezed,
    Object? jenisKontrak = freezed,
    Object? divisiUser = freezed,
    Object? namaDivisi = freezed,
    Object? namaProyek = freezed,
    Object? divisiKode = freezed,
    Object? noBap = freezed,
    Object? namaPerusahaan = freezed,
    Object? idPengendalianSubkon = freezed,
    Object? statusPostInvoice = freezed,
    Object? labelPostInvoice = freezed,
    Object? canVerify = freezed,
    Object? nilai = freezed,
    Object? milestones = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      statusInput: freezed == statusInput
          ? _value.statusInput
          : statusInput // ignore: cast_nullable_to_non_nullable
              as int?,
      jenisKontrak: freezed == jenisKontrak
          ? _value.jenisKontrak
          : jenisKontrak // ignore: cast_nullable_to_non_nullable
              as String?,
      divisiUser: freezed == divisiUser
          ? _value.divisiUser
          : divisiUser // ignore: cast_nullable_to_non_nullable
              as String?,
      namaDivisi: freezed == namaDivisi
          ? _value.namaDivisi
          : namaDivisi // ignore: cast_nullable_to_non_nullable
              as String?,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiKode: freezed == divisiKode
          ? _value.divisiKode
          : divisiKode // ignore: cast_nullable_to_non_nullable
              as String?,
      noBap: freezed == noBap
          ? _value.noBap
          : noBap // ignore: cast_nullable_to_non_nullable
              as String?,
      namaPerusahaan: freezed == namaPerusahaan
          ? _value.namaPerusahaan
          : namaPerusahaan // ignore: cast_nullable_to_non_nullable
              as String?,
      idPengendalianSubkon: freezed == idPengendalianSubkon
          ? _value.idPengendalianSubkon
          : idPengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as int?,
      statusPostInvoice: freezed == statusPostInvoice
          ? _value.statusPostInvoice
          : statusPostInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      labelPostInvoice: freezed == labelPostInvoice
          ? _value.labelPostInvoice
          : labelPostInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      canVerify: freezed == canVerify
          ? _value.canVerify
          : canVerify // ignore: cast_nullable_to_non_nullable
              as bool?,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as int?,
      milestones: freezed == milestones
          ? _value.milestones
          : milestones // ignore: cast_nullable_to_non_nullable
              as List<PostInvoiceMilestoneResponse>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostInvoiceItemResponseImplCopyWith<$Res>
    implements $PostInvoiceItemResponseCopyWith<$Res> {
  factory _$$PostInvoiceItemResponseImplCopyWith(
          _$PostInvoiceItemResponseImpl value,
          $Res Function(_$PostInvoiceItemResponseImpl) then) =
      __$$PostInvoiceItemResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "status_input") int? statusInput,
      @JsonKey(name: "jenis_kontrak") String? jenisKontrak,
      @JsonKey(name: "divisi_user") String? divisiUser,
      @JsonKey(name: "nama_divisi") String? namaDivisi,
      @JsonKey(name: "nama_proyek") dynamic namaProyek,
      @JsonKey(name: "divisi_kode") String? divisiKode,
      @JsonKey(name: "no_bap") String? noBap,
      @JsonKey(name: "nama_perusahaan") String? namaPerusahaan,
      @JsonKey(name: "id_pengendalian_subkon") int? idPengendalianSubkon,
      @JsonKey(name: "status_post_invoice") String? statusPostInvoice,
      @JsonKey(name: "label_post_invoice") String? labelPostInvoice,
      @JsonKey(name: "can_verify") bool? canVerify,
      @JsonKey(name: "nilai") int? nilai,
      @JsonKey(name: "milestones")
      List<PostInvoiceMilestoneResponse>? milestones});
}

/// @nodoc
class __$$PostInvoiceItemResponseImplCopyWithImpl<$Res>
    extends _$PostInvoiceItemResponseCopyWithImpl<$Res,
        _$PostInvoiceItemResponseImpl>
    implements _$$PostInvoiceItemResponseImplCopyWith<$Res> {
  __$$PostInvoiceItemResponseImplCopyWithImpl(
      _$PostInvoiceItemResponseImpl _value,
      $Res Function(_$PostInvoiceItemResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? statusInput = freezed,
    Object? jenisKontrak = freezed,
    Object? divisiUser = freezed,
    Object? namaDivisi = freezed,
    Object? namaProyek = freezed,
    Object? divisiKode = freezed,
    Object? noBap = freezed,
    Object? namaPerusahaan = freezed,
    Object? idPengendalianSubkon = freezed,
    Object? statusPostInvoice = freezed,
    Object? labelPostInvoice = freezed,
    Object? canVerify = freezed,
    Object? nilai = freezed,
    Object? milestones = freezed,
  }) {
    return _then(_$PostInvoiceItemResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      statusInput: freezed == statusInput
          ? _value.statusInput
          : statusInput // ignore: cast_nullable_to_non_nullable
              as int?,
      jenisKontrak: freezed == jenisKontrak
          ? _value.jenisKontrak
          : jenisKontrak // ignore: cast_nullable_to_non_nullable
              as String?,
      divisiUser: freezed == divisiUser
          ? _value.divisiUser
          : divisiUser // ignore: cast_nullable_to_non_nullable
              as String?,
      namaDivisi: freezed == namaDivisi
          ? _value.namaDivisi
          : namaDivisi // ignore: cast_nullable_to_non_nullable
              as String?,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiKode: freezed == divisiKode
          ? _value.divisiKode
          : divisiKode // ignore: cast_nullable_to_non_nullable
              as String?,
      noBap: freezed == noBap
          ? _value.noBap
          : noBap // ignore: cast_nullable_to_non_nullable
              as String?,
      namaPerusahaan: freezed == namaPerusahaan
          ? _value.namaPerusahaan
          : namaPerusahaan // ignore: cast_nullable_to_non_nullable
              as String?,
      idPengendalianSubkon: freezed == idPengendalianSubkon
          ? _value.idPengendalianSubkon
          : idPengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as int?,
      statusPostInvoice: freezed == statusPostInvoice
          ? _value.statusPostInvoice
          : statusPostInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      labelPostInvoice: freezed == labelPostInvoice
          ? _value.labelPostInvoice
          : labelPostInvoice // ignore: cast_nullable_to_non_nullable
              as String?,
      canVerify: freezed == canVerify
          ? _value.canVerify
          : canVerify // ignore: cast_nullable_to_non_nullable
              as bool?,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as int?,
      milestones: freezed == milestones
          ? _value._milestones
          : milestones // ignore: cast_nullable_to_non_nullable
              as List<PostInvoiceMilestoneResponse>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PostInvoiceItemResponseImpl implements _PostInvoiceItemResponse {
  const _$PostInvoiceItemResponseImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "status_input") this.statusInput,
      @JsonKey(name: "jenis_kontrak") this.jenisKontrak,
      @JsonKey(name: "divisi_user") this.divisiUser,
      @JsonKey(name: "nama_divisi") this.namaDivisi,
      @JsonKey(name: "nama_proyek") this.namaProyek,
      @JsonKey(name: "divisi_kode") this.divisiKode,
      @JsonKey(name: "no_bap") this.noBap,
      @JsonKey(name: "nama_perusahaan") this.namaPerusahaan,
      @JsonKey(name: "id_pengendalian_subkon") this.idPengendalianSubkon,
      @JsonKey(name: "status_post_invoice") this.statusPostInvoice,
      @JsonKey(name: "label_post_invoice") this.labelPostInvoice,
      @JsonKey(name: "can_verify") this.canVerify,
      @JsonKey(name: "nilai") this.nilai,
      @JsonKey(name: "milestones")
      final List<PostInvoiceMilestoneResponse>? milestones})
      : _milestones = milestones;

  factory _$PostInvoiceItemResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostInvoiceItemResponseImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "status_input")
  final int? statusInput;
  @override
  @JsonKey(name: "jenis_kontrak")
  final String? jenisKontrak;
  @override
  @JsonKey(name: "divisi_user")
  final String? divisiUser;
  @override
  @JsonKey(name: "nama_divisi")
  final String? namaDivisi;
  @override
  @JsonKey(name: "nama_proyek")
  final dynamic namaProyek;
  @override
  @JsonKey(name: "divisi_kode")
  final String? divisiKode;
  @override
  @JsonKey(name: "no_bap")
  final String? noBap;
  @override
  @JsonKey(name: "nama_perusahaan")
  final String? namaPerusahaan;
  @override
  @JsonKey(name: "id_pengendalian_subkon")
  final int? idPengendalianSubkon;
  @override
  @JsonKey(name: "status_post_invoice")
  final String? statusPostInvoice;
  @override
  @JsonKey(name: "label_post_invoice")
  final String? labelPostInvoice;
  @override
  @JsonKey(name: "can_verify")
  final bool? canVerify;
  @override
  @JsonKey(name: "nilai")
  final int? nilai;
  final List<PostInvoiceMilestoneResponse>? _milestones;
  @override
  @JsonKey(name: "milestones")
  List<PostInvoiceMilestoneResponse>? get milestones {
    final value = _milestones;
    if (value == null) return null;
    if (_milestones is EqualUnmodifiableListView) return _milestones;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'PostInvoiceItemResponse(id: $id, statusInput: $statusInput, jenisKontrak: $jenisKontrak, divisiUser: $divisiUser, namaDivisi: $namaDivisi, namaProyek: $namaProyek, divisiKode: $divisiKode, noBap: $noBap, namaPerusahaan: $namaPerusahaan, idPengendalianSubkon: $idPengendalianSubkon, statusPostInvoice: $statusPostInvoice, labelPostInvoice: $labelPostInvoice, canVerify: $canVerify, nilai: $nilai, milestones: $milestones)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostInvoiceItemResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.statusInput, statusInput) ||
                other.statusInput == statusInput) &&
            (identical(other.jenisKontrak, jenisKontrak) ||
                other.jenisKontrak == jenisKontrak) &&
            (identical(other.divisiUser, divisiUser) ||
                other.divisiUser == divisiUser) &&
            (identical(other.namaDivisi, namaDivisi) ||
                other.namaDivisi == namaDivisi) &&
            const DeepCollectionEquality()
                .equals(other.namaProyek, namaProyek) &&
            (identical(other.divisiKode, divisiKode) ||
                other.divisiKode == divisiKode) &&
            (identical(other.noBap, noBap) || other.noBap == noBap) &&
            (identical(other.namaPerusahaan, namaPerusahaan) ||
                other.namaPerusahaan == namaPerusahaan) &&
            (identical(other.idPengendalianSubkon, idPengendalianSubkon) ||
                other.idPengendalianSubkon == idPengendalianSubkon) &&
            (identical(other.statusPostInvoice, statusPostInvoice) ||
                other.statusPostInvoice == statusPostInvoice) &&
            (identical(other.labelPostInvoice, labelPostInvoice) ||
                other.labelPostInvoice == labelPostInvoice) &&
            (identical(other.canVerify, canVerify) ||
                other.canVerify == canVerify) &&
            (identical(other.nilai, nilai) || other.nilai == nilai) &&
            const DeepCollectionEquality()
                .equals(other._milestones, _milestones));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      statusInput,
      jenisKontrak,
      divisiUser,
      namaDivisi,
      const DeepCollectionEquality().hash(namaProyek),
      divisiKode,
      noBap,
      namaPerusahaan,
      idPengendalianSubkon,
      statusPostInvoice,
      labelPostInvoice,
      canVerify,
      nilai,
      const DeepCollectionEquality().hash(_milestones));

  /// Create a copy of PostInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostInvoiceItemResponseImplCopyWith<_$PostInvoiceItemResponseImpl>
      get copyWith => __$$PostInvoiceItemResponseImplCopyWithImpl<
          _$PostInvoiceItemResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostInvoiceItemResponseImplToJson(
      this,
    );
  }
}

abstract class _PostInvoiceItemResponse implements PostInvoiceItemResponse {
  const factory _PostInvoiceItemResponse(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "status_input") final int? statusInput,
      @JsonKey(name: "jenis_kontrak") final String? jenisKontrak,
      @JsonKey(name: "divisi_user") final String? divisiUser,
      @JsonKey(name: "nama_divisi") final String? namaDivisi,
      @JsonKey(name: "nama_proyek") final dynamic namaProyek,
      @JsonKey(name: "divisi_kode") final String? divisiKode,
      @JsonKey(name: "no_bap") final String? noBap,
      @JsonKey(name: "nama_perusahaan") final String? namaPerusahaan,
      @JsonKey(name: "id_pengendalian_subkon") final int? idPengendalianSubkon,
      @JsonKey(name: "status_post_invoice") final String? statusPostInvoice,
      @JsonKey(name: "label_post_invoice") final String? labelPostInvoice,
      @JsonKey(name: "can_verify") final bool? canVerify,
      @JsonKey(name: "nilai") final int? nilai,
      @JsonKey(name: "milestones")
      final List<PostInvoiceMilestoneResponse>?
          milestones}) = _$PostInvoiceItemResponseImpl;

  factory _PostInvoiceItemResponse.fromJson(Map<String, dynamic> json) =
      _$PostInvoiceItemResponseImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "status_input")
  int? get statusInput;
  @override
  @JsonKey(name: "jenis_kontrak")
  String? get jenisKontrak;
  @override
  @JsonKey(name: "divisi_user")
  String? get divisiUser;
  @override
  @JsonKey(name: "nama_divisi")
  String? get namaDivisi;
  @override
  @JsonKey(name: "nama_proyek")
  dynamic get namaProyek;
  @override
  @JsonKey(name: "divisi_kode")
  String? get divisiKode;
  @override
  @JsonKey(name: "no_bap")
  String? get noBap;
  @override
  @JsonKey(name: "nama_perusahaan")
  String? get namaPerusahaan;
  @override
  @JsonKey(name: "id_pengendalian_subkon")
  int? get idPengendalianSubkon;
  @override
  @JsonKey(name: "status_post_invoice")
  String? get statusPostInvoice;
  @override
  @JsonKey(name: "label_post_invoice")
  String? get labelPostInvoice;
  @override
  @JsonKey(name: "can_verify")
  bool? get canVerify;
  @override
  @JsonKey(name: "nilai")
  int? get nilai;
  @override
  @JsonKey(name: "milestones")
  List<PostInvoiceMilestoneResponse>? get milestones;

  /// Create a copy of PostInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostInvoiceItemResponseImplCopyWith<_$PostInvoiceItemResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PostInvoiceMilestoneResponse _$PostInvoiceMilestoneResponseFromJson(
    Map<String, dynamic> json) {
  return _PostInvoiceMilestoneResponse.fromJson(json);
}

/// @nodoc
mixin _$PostInvoiceMilestoneResponse {
  @JsonKey(name: 'label')
  dynamic get label => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  dynamic get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'posisi_saat_ini')
  dynamic get posisiSaatIni => throw _privateConstructorUsedError;

  /// Serializes this PostInvoiceMilestoneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostInvoiceMilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostInvoiceMilestoneResponseCopyWith<PostInvoiceMilestoneResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostInvoiceMilestoneResponseCopyWith<$Res> {
  factory $PostInvoiceMilestoneResponseCopyWith(
          PostInvoiceMilestoneResponse value,
          $Res Function(PostInvoiceMilestoneResponse) then) =
      _$PostInvoiceMilestoneResponseCopyWithImpl<$Res,
          PostInvoiceMilestoneResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'label') dynamic label,
      @JsonKey(name: 'status') dynamic status,
      @JsonKey(name: 'posisi_saat_ini') dynamic posisiSaatIni});
}

/// @nodoc
class _$PostInvoiceMilestoneResponseCopyWithImpl<$Res,
        $Val extends PostInvoiceMilestoneResponse>
    implements $PostInvoiceMilestoneResponseCopyWith<$Res> {
  _$PostInvoiceMilestoneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostInvoiceMilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
    Object? status = freezed,
    Object? posisiSaatIni = freezed,
  }) {
    return _then(_value.copyWith(
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as dynamic,
      posisiSaatIni: freezed == posisiSaatIni
          ? _value.posisiSaatIni
          : posisiSaatIni // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostInvoiceMilestoneResponseImplCopyWith<$Res>
    implements $PostInvoiceMilestoneResponseCopyWith<$Res> {
  factory _$$PostInvoiceMilestoneResponseImplCopyWith(
          _$PostInvoiceMilestoneResponseImpl value,
          $Res Function(_$PostInvoiceMilestoneResponseImpl) then) =
      __$$PostInvoiceMilestoneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'label') dynamic label,
      @JsonKey(name: 'status') dynamic status,
      @JsonKey(name: 'posisi_saat_ini') dynamic posisiSaatIni});
}

/// @nodoc
class __$$PostInvoiceMilestoneResponseImplCopyWithImpl<$Res>
    extends _$PostInvoiceMilestoneResponseCopyWithImpl<$Res,
        _$PostInvoiceMilestoneResponseImpl>
    implements _$$PostInvoiceMilestoneResponseImplCopyWith<$Res> {
  __$$PostInvoiceMilestoneResponseImplCopyWithImpl(
      _$PostInvoiceMilestoneResponseImpl _value,
      $Res Function(_$PostInvoiceMilestoneResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PostInvoiceMilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
    Object? status = freezed,
    Object? posisiSaatIni = freezed,
  }) {
    return _then(_$PostInvoiceMilestoneResponseImpl(
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as dynamic,
      posisiSaatIni: freezed == posisiSaatIni
          ? _value.posisiSaatIni
          : posisiSaatIni // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PostInvoiceMilestoneResponseImpl
    implements _PostInvoiceMilestoneResponse {
  const _$PostInvoiceMilestoneResponseImpl(
      {@JsonKey(name: 'label') this.label,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'posisi_saat_ini') this.posisiSaatIni});

  factory _$PostInvoiceMilestoneResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PostInvoiceMilestoneResponseImplFromJson(json);

  @override
  @JsonKey(name: 'label')
  final dynamic label;
  @override
  @JsonKey(name: 'status')
  final dynamic status;
  @override
  @JsonKey(name: 'posisi_saat_ini')
  final dynamic posisiSaatIni;

  @override
  String toString() {
    return 'PostInvoiceMilestoneResponse(label: $label, status: $status, posisiSaatIni: $posisiSaatIni)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostInvoiceMilestoneResponseImpl &&
            const DeepCollectionEquality().equals(other.label, label) &&
            const DeepCollectionEquality().equals(other.status, status) &&
            const DeepCollectionEquality()
                .equals(other.posisiSaatIni, posisiSaatIni));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(label),
      const DeepCollectionEquality().hash(status),
      const DeepCollectionEquality().hash(posisiSaatIni));

  /// Create a copy of PostInvoiceMilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostInvoiceMilestoneResponseImplCopyWith<
          _$PostInvoiceMilestoneResponseImpl>
      get copyWith => __$$PostInvoiceMilestoneResponseImplCopyWithImpl<
          _$PostInvoiceMilestoneResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostInvoiceMilestoneResponseImplToJson(
      this,
    );
  }
}

abstract class _PostInvoiceMilestoneResponse
    implements PostInvoiceMilestoneResponse {
  const factory _PostInvoiceMilestoneResponse(
          {@JsonKey(name: 'label') final dynamic label,
          @JsonKey(name: 'status') final dynamic status,
          @JsonKey(name: 'posisi_saat_ini') final dynamic posisiSaatIni}) =
      _$PostInvoiceMilestoneResponseImpl;

  factory _PostInvoiceMilestoneResponse.fromJson(Map<String, dynamic> json) =
      _$PostInvoiceMilestoneResponseImpl.fromJson;

  @override
  @JsonKey(name: 'label')
  dynamic get label;
  @override
  @JsonKey(name: 'status')
  dynamic get status;
  @override
  @JsonKey(name: 'posisi_saat_ini')
  dynamic get posisiSaatIni;

  /// Create a copy of PostInvoiceMilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostInvoiceMilestoneResponseImplCopyWith<
          _$PostInvoiceMilestoneResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
