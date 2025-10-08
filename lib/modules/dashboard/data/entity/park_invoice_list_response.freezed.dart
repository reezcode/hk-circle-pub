// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_invoice_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ParkInvoiceListResponse _$ParkInvoiceListResponseFromJson(
    Map<String, dynamic> json) {
  return _ParkInvoiceListResponse.fromJson(json);
}

/// @nodoc
mixin _$ParkInvoiceListResponse {
  @JsonKey(name: 'data')
  List<ParkInvoiceItemResponse>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: 'total')
  int? get total => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalPage')
  int? get totalPage => throw _privateConstructorUsedError;
  @JsonKey(name: 'success')
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this ParkInvoiceListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkInvoiceListResponseCopyWith<ParkInvoiceListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkInvoiceListResponseCopyWith<$Res> {
  factory $ParkInvoiceListResponseCopyWith(ParkInvoiceListResponse value,
          $Res Function(ParkInvoiceListResponse) then) =
      _$ParkInvoiceListResponseCopyWithImpl<$Res, ParkInvoiceListResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'data') List<ParkInvoiceItemResponse>? data,
      @JsonKey(name: 'total') int? total,
      @JsonKey(name: 'totalPage') int? totalPage,
      @JsonKey(name: 'success') bool? success});
}

/// @nodoc
class _$ParkInvoiceListResponseCopyWithImpl<$Res,
        $Val extends ParkInvoiceListResponse>
    implements $ParkInvoiceListResponseCopyWith<$Res> {
  _$ParkInvoiceListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkInvoiceListResponse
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
              as List<ParkInvoiceItemResponse>?,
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
abstract class _$$ParkInvoiceListResponseImplCopyWith<$Res>
    implements $ParkInvoiceListResponseCopyWith<$Res> {
  factory _$$ParkInvoiceListResponseImplCopyWith(
          _$ParkInvoiceListResponseImpl value,
          $Res Function(_$ParkInvoiceListResponseImpl) then) =
      __$$ParkInvoiceListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'data') List<ParkInvoiceItemResponse>? data,
      @JsonKey(name: 'total') int? total,
      @JsonKey(name: 'totalPage') int? totalPage,
      @JsonKey(name: 'success') bool? success});
}

/// @nodoc
class __$$ParkInvoiceListResponseImplCopyWithImpl<$Res>
    extends _$ParkInvoiceListResponseCopyWithImpl<$Res,
        _$ParkInvoiceListResponseImpl>
    implements _$$ParkInvoiceListResponseImplCopyWith<$Res> {
  __$$ParkInvoiceListResponseImplCopyWithImpl(
      _$ParkInvoiceListResponseImpl _value,
      $Res Function(_$ParkInvoiceListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParkInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? total = freezed,
    Object? totalPage = freezed,
    Object? success = freezed,
  }) {
    return _then(_$ParkInvoiceListResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ParkInvoiceItemResponse>?,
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
class _$ParkInvoiceListResponseImpl implements _ParkInvoiceListResponse {
  const _$ParkInvoiceListResponseImpl(
      {@JsonKey(name: 'data') final List<ParkInvoiceItemResponse>? data,
      @JsonKey(name: 'total') this.total,
      @JsonKey(name: 'totalPage') this.totalPage,
      @JsonKey(name: 'success') this.success})
      : _data = data;

  factory _$ParkInvoiceListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkInvoiceListResponseImplFromJson(json);

  final List<ParkInvoiceItemResponse>? _data;
  @override
  @JsonKey(name: 'data')
  List<ParkInvoiceItemResponse>? get data {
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
    return 'ParkInvoiceListResponse(data: $data, total: $total, totalPage: $totalPage, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkInvoiceListResponseImpl &&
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

  /// Create a copy of ParkInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkInvoiceListResponseImplCopyWith<_$ParkInvoiceListResponseImpl>
      get copyWith => __$$ParkInvoiceListResponseImplCopyWithImpl<
          _$ParkInvoiceListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkInvoiceListResponseImplToJson(
      this,
    );
  }
}

abstract class _ParkInvoiceListResponse implements ParkInvoiceListResponse {
  const factory _ParkInvoiceListResponse(
          {@JsonKey(name: 'data') final List<ParkInvoiceItemResponse>? data,
          @JsonKey(name: 'total') final int? total,
          @JsonKey(name: 'totalPage') final int? totalPage,
          @JsonKey(name: 'success') final bool? success}) =
      _$ParkInvoiceListResponseImpl;

  factory _ParkInvoiceListResponse.fromJson(Map<String, dynamic> json) =
      _$ParkInvoiceListResponseImpl.fromJson;

  @override
  @JsonKey(name: 'data')
  List<ParkInvoiceItemResponse>? get data;
  @override
  @JsonKey(name: 'total')
  int? get total;
  @override
  @JsonKey(name: 'totalPage')
  int? get totalPage;
  @override
  @JsonKey(name: 'success')
  bool? get success;

  /// Create a copy of ParkInvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkInvoiceListResponseImplCopyWith<_$ParkInvoiceListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ParkInvoiceItemResponse _$ParkInvoiceItemResponseFromJson(
    Map<String, dynamic> json) {
  return _ParkInvoiceItemResponse.fromJson(json);
}

/// @nodoc
mixin _$ParkInvoiceItemResponse {
  @JsonKey(name: 'id')
  dynamic get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_input')
  dynamic get statusInput => throw _privateConstructorUsedError;
  @JsonKey(name: 'jenis_kontrak')
  dynamic get jenisKontrak => throw _privateConstructorUsedError;
  @JsonKey(name: 'divisi_user')
  dynamic get divisiUser => throw _privateConstructorUsedError;
  @JsonKey(name: 'divisi_kode')
  dynamic get divisiKode => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_divisi')
  dynamic get namaDivisi => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_spk')
  dynamic get noSpk => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_bap')
  dynamic get noBap => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_perusahaan')
  dynamic get namaPerusahaan => throw _privateConstructorUsedError;
  @JsonKey(name: 'id_pengendalian_subkon')
  dynamic get idPengendalianSubkon => throw _privateConstructorUsedError;
  @JsonKey(name: 'id_lelang')
  dynamic get idLelang => throw _privateConstructorUsedError;
  @JsonKey(name: 'urutan')
  dynamic get urutan => throw _privateConstructorUsedError;
  @JsonKey(name: 'kelengkapan_partner')
  dynamic get kelengkapanPartner => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_kelengkapan_partner')
  dynamic get statusKelengkapanPartner => throw _privateConstructorUsedError;
  @JsonKey(name: 'kelengkapan_sam')
  dynamic get kelengkapanSam => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_kelengkapan_sam')
  dynamic get statusKelengkapanSam => throw _privateConstructorUsedError;
  @JsonKey(name: 'kelengkapan_kapro')
  dynamic get kelengkapanKapro => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_kelengkapan_kapro')
  dynamic get statusKelengkapanKapro => throw _privateConstructorUsedError;
  @JsonKey(name: 'verifikasi_operasi')
  dynamic get verifikasiOperasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_verifikasi_operasi')
  dynamic get statusVerifikasiOperasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_verifikasi_operasi')
  dynamic get labelVerifikasiOperasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_verifikator_operasi')
  dynamic get usernameVerifikatorOperasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_verifikator_operasi')
  dynamic get namaVerifikatorOperasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'verifikasi_procurement')
  dynamic get verifikasiProcurement => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_verifikasi_procurement')
  dynamic get statusVerifikasiProcurement => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_verifikasi_procurement')
  dynamic get labelVerifikasiProcurement => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_verifikator_procurement')
  dynamic get usernameVerifikatorProcurement =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_verifikator_procurement')
  dynamic get namaVerifikatorProcurement => throw _privateConstructorUsedError;
  @JsonKey(name: 'verifikasi_keuangan')
  dynamic get verifikasiKeuangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_verifikasi_keuangan')
  dynamic get statusVerifikasiKeuangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_verifikasi_keuangan')
  dynamic get labelVerifikasiKeuangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_verifikator_keuangan')
  dynamic get usernameVerifikatorKeuangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_verifikator_keuangan')
  dynamic get namaVerifikatorKeuangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'verifikasi_svp')
  dynamic get verifikasiSvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_verifikasi_svp')
  dynamic get statusVerifikasiSvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_verifikasi_svp')
  dynamic get labelVerifikasiSvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_verifikator_svp')
  dynamic get usernameVerifikatorSvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_verifikator_svp')
  dynamic get namaVerifikatorSvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'verifikasi_evp')
  dynamic get verifikasiEvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_verifikasi_evp')
  dynamic get statusVerifikasiEvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_verifikasi_evp')
  dynamic get labelVerifikasiEvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'username_verifikator_evp')
  dynamic get usernameVerifikatorEvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_verifikator_evp')
  dynamic get namaVerifikatorEvp => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_proyek')
  dynamic get namaProyek => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai')
  dynamic get nilai => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_park_invoice')
  dynamic get statusParkInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: 'label_park_invoice')
  dynamic get labelParkInvoice => throw _privateConstructorUsedError;
  @JsonKey(name: 'milestones')
  List<MilestoneResponse>? get milestones => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_verify')
  dynamic get canVerify => throw _privateConstructorUsedError;

  /// Serializes this ParkInvoiceItemResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkInvoiceItemResponseCopyWith<ParkInvoiceItemResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkInvoiceItemResponseCopyWith<$Res> {
  factory $ParkInvoiceItemResponseCopyWith(ParkInvoiceItemResponse value,
          $Res Function(ParkInvoiceItemResponse) then) =
      _$ParkInvoiceItemResponseCopyWithImpl<$Res, ParkInvoiceItemResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') dynamic id,
      @JsonKey(name: 'status_input') dynamic statusInput,
      @JsonKey(name: 'jenis_kontrak') dynamic jenisKontrak,
      @JsonKey(name: 'divisi_user') dynamic divisiUser,
      @JsonKey(name: 'divisi_kode') dynamic divisiKode,
      @JsonKey(name: 'nama_divisi') dynamic namaDivisi,
      @JsonKey(name: 'no_spk') dynamic noSpk,
      @JsonKey(name: 'no_bap') dynamic noBap,
      @JsonKey(name: 'nama_perusahaan') dynamic namaPerusahaan,
      @JsonKey(name: 'id_pengendalian_subkon') dynamic idPengendalianSubkon,
      @JsonKey(name: 'id_lelang') dynamic idLelang,
      @JsonKey(name: 'urutan') dynamic urutan,
      @JsonKey(name: 'kelengkapan_partner') dynamic kelengkapanPartner,
      @JsonKey(name: 'status_kelengkapan_partner')
      dynamic statusKelengkapanPartner,
      @JsonKey(name: 'kelengkapan_sam') dynamic kelengkapanSam,
      @JsonKey(name: 'status_kelengkapan_sam') dynamic statusKelengkapanSam,
      @JsonKey(name: 'kelengkapan_kapro') dynamic kelengkapanKapro,
      @JsonKey(name: 'status_kelengkapan_kapro') dynamic statusKelengkapanKapro,
      @JsonKey(name: 'verifikasi_operasi') dynamic verifikasiOperasi,
      @JsonKey(name: 'status_verifikasi_operasi')
      dynamic statusVerifikasiOperasi,
      @JsonKey(name: 'label_verifikasi_operasi') dynamic labelVerifikasiOperasi,
      @JsonKey(name: 'username_verifikator_operasi')
      dynamic usernameVerifikatorOperasi,
      @JsonKey(name: 'nama_verifikator_operasi') dynamic namaVerifikatorOperasi,
      @JsonKey(name: 'verifikasi_procurement') dynamic verifikasiProcurement,
      @JsonKey(name: 'status_verifikasi_procurement')
      dynamic statusVerifikasiProcurement,
      @JsonKey(name: 'label_verifikasi_procurement')
      dynamic labelVerifikasiProcurement,
      @JsonKey(name: 'username_verifikator_procurement')
      dynamic usernameVerifikatorProcurement,
      @JsonKey(name: 'nama_verifikator_procurement')
      dynamic namaVerifikatorProcurement,
      @JsonKey(name: 'verifikasi_keuangan') dynamic verifikasiKeuangan,
      @JsonKey(name: 'status_verifikasi_keuangan')
      dynamic statusVerifikasiKeuangan,
      @JsonKey(name: 'label_verifikasi_keuangan')
      dynamic labelVerifikasiKeuangan,
      @JsonKey(name: 'username_verifikator_keuangan')
      dynamic usernameVerifikatorKeuangan,
      @JsonKey(name: 'nama_verifikator_keuangan')
      dynamic namaVerifikatorKeuangan,
      @JsonKey(name: 'verifikasi_svp') dynamic verifikasiSvp,
      @JsonKey(name: 'status_verifikasi_svp') dynamic statusVerifikasiSvp,
      @JsonKey(name: 'label_verifikasi_svp') dynamic labelVerifikasiSvp,
      @JsonKey(name: 'username_verifikator_svp') dynamic usernameVerifikatorSvp,
      @JsonKey(name: 'nama_verifikator_svp') dynamic namaVerifikatorSvp,
      @JsonKey(name: 'verifikasi_evp') dynamic verifikasiEvp,
      @JsonKey(name: 'status_verifikasi_evp') dynamic statusVerifikasiEvp,
      @JsonKey(name: 'label_verifikasi_evp') dynamic labelVerifikasiEvp,
      @JsonKey(name: 'username_verifikator_evp') dynamic usernameVerifikatorEvp,
      @JsonKey(name: 'nama_verifikator_evp') dynamic namaVerifikatorEvp,
      @JsonKey(name: 'nama_proyek') dynamic namaProyek,
      @JsonKey(name: 'nilai') dynamic nilai,
      @JsonKey(name: 'status_park_invoice') dynamic statusParkInvoice,
      @JsonKey(name: 'label_park_invoice') dynamic labelParkInvoice,
      @JsonKey(name: 'milestones') List<MilestoneResponse>? milestones,
      @JsonKey(name: 'can_verify') dynamic canVerify});
}

/// @nodoc
class _$ParkInvoiceItemResponseCopyWithImpl<$Res,
        $Val extends ParkInvoiceItemResponse>
    implements $ParkInvoiceItemResponseCopyWith<$Res> {
  _$ParkInvoiceItemResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? statusInput = freezed,
    Object? jenisKontrak = freezed,
    Object? divisiUser = freezed,
    Object? divisiKode = freezed,
    Object? namaDivisi = freezed,
    Object? noSpk = freezed,
    Object? noBap = freezed,
    Object? namaPerusahaan = freezed,
    Object? idPengendalianSubkon = freezed,
    Object? idLelang = freezed,
    Object? urutan = freezed,
    Object? kelengkapanPartner = freezed,
    Object? statusKelengkapanPartner = freezed,
    Object? kelengkapanSam = freezed,
    Object? statusKelengkapanSam = freezed,
    Object? kelengkapanKapro = freezed,
    Object? statusKelengkapanKapro = freezed,
    Object? verifikasiOperasi = freezed,
    Object? statusVerifikasiOperasi = freezed,
    Object? labelVerifikasiOperasi = freezed,
    Object? usernameVerifikatorOperasi = freezed,
    Object? namaVerifikatorOperasi = freezed,
    Object? verifikasiProcurement = freezed,
    Object? statusVerifikasiProcurement = freezed,
    Object? labelVerifikasiProcurement = freezed,
    Object? usernameVerifikatorProcurement = freezed,
    Object? namaVerifikatorProcurement = freezed,
    Object? verifikasiKeuangan = freezed,
    Object? statusVerifikasiKeuangan = freezed,
    Object? labelVerifikasiKeuangan = freezed,
    Object? usernameVerifikatorKeuangan = freezed,
    Object? namaVerifikatorKeuangan = freezed,
    Object? verifikasiSvp = freezed,
    Object? statusVerifikasiSvp = freezed,
    Object? labelVerifikasiSvp = freezed,
    Object? usernameVerifikatorSvp = freezed,
    Object? namaVerifikatorSvp = freezed,
    Object? verifikasiEvp = freezed,
    Object? statusVerifikasiEvp = freezed,
    Object? labelVerifikasiEvp = freezed,
    Object? usernameVerifikatorEvp = freezed,
    Object? namaVerifikatorEvp = freezed,
    Object? namaProyek = freezed,
    Object? nilai = freezed,
    Object? statusParkInvoice = freezed,
    Object? labelParkInvoice = freezed,
    Object? milestones = freezed,
    Object? canVerify = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusInput: freezed == statusInput
          ? _value.statusInput
          : statusInput // ignore: cast_nullable_to_non_nullable
              as dynamic,
      jenisKontrak: freezed == jenisKontrak
          ? _value.jenisKontrak
          : jenisKontrak // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiUser: freezed == divisiUser
          ? _value.divisiUser
          : divisiUser // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiKode: freezed == divisiKode
          ? _value.divisiKode
          : divisiKode // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaDivisi: freezed == namaDivisi
          ? _value.namaDivisi
          : namaDivisi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      noSpk: freezed == noSpk
          ? _value.noSpk
          : noSpk // ignore: cast_nullable_to_non_nullable
              as dynamic,
      noBap: freezed == noBap
          ? _value.noBap
          : noBap // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaPerusahaan: freezed == namaPerusahaan
          ? _value.namaPerusahaan
          : namaPerusahaan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      idPengendalianSubkon: freezed == idPengendalianSubkon
          ? _value.idPengendalianSubkon
          : idPengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as dynamic,
      idLelang: freezed == idLelang
          ? _value.idLelang
          : idLelang // ignore: cast_nullable_to_non_nullable
              as dynamic,
      urutan: freezed == urutan
          ? _value.urutan
          : urutan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanPartner: freezed == kelengkapanPartner
          ? _value.kelengkapanPartner
          : kelengkapanPartner // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusKelengkapanPartner: freezed == statusKelengkapanPartner
          ? _value.statusKelengkapanPartner
          : statusKelengkapanPartner // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanSam: freezed == kelengkapanSam
          ? _value.kelengkapanSam
          : kelengkapanSam // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusKelengkapanSam: freezed == statusKelengkapanSam
          ? _value.statusKelengkapanSam
          : statusKelengkapanSam // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanKapro: freezed == kelengkapanKapro
          ? _value.kelengkapanKapro
          : kelengkapanKapro // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusKelengkapanKapro: freezed == statusKelengkapanKapro
          ? _value.statusKelengkapanKapro
          : statusKelengkapanKapro // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiOperasi: freezed == verifikasiOperasi
          ? _value.verifikasiOperasi
          : verifikasiOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiOperasi: freezed == statusVerifikasiOperasi
          ? _value.statusVerifikasiOperasi
          : statusVerifikasiOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiOperasi: freezed == labelVerifikasiOperasi
          ? _value.labelVerifikasiOperasi
          : labelVerifikasiOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorOperasi: freezed == usernameVerifikatorOperasi
          ? _value.usernameVerifikatorOperasi
          : usernameVerifikatorOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorOperasi: freezed == namaVerifikatorOperasi
          ? _value.namaVerifikatorOperasi
          : namaVerifikatorOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiProcurement: freezed == verifikasiProcurement
          ? _value.verifikasiProcurement
          : verifikasiProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiProcurement: freezed == statusVerifikasiProcurement
          ? _value.statusVerifikasiProcurement
          : statusVerifikasiProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiProcurement: freezed == labelVerifikasiProcurement
          ? _value.labelVerifikasiProcurement
          : labelVerifikasiProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorProcurement: freezed == usernameVerifikatorProcurement
          ? _value.usernameVerifikatorProcurement
          : usernameVerifikatorProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorProcurement: freezed == namaVerifikatorProcurement
          ? _value.namaVerifikatorProcurement
          : namaVerifikatorProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiKeuangan: freezed == verifikasiKeuangan
          ? _value.verifikasiKeuangan
          : verifikasiKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiKeuangan: freezed == statusVerifikasiKeuangan
          ? _value.statusVerifikasiKeuangan
          : statusVerifikasiKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiKeuangan: freezed == labelVerifikasiKeuangan
          ? _value.labelVerifikasiKeuangan
          : labelVerifikasiKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorKeuangan: freezed == usernameVerifikatorKeuangan
          ? _value.usernameVerifikatorKeuangan
          : usernameVerifikatorKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorKeuangan: freezed == namaVerifikatorKeuangan
          ? _value.namaVerifikatorKeuangan
          : namaVerifikatorKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiSvp: freezed == verifikasiSvp
          ? _value.verifikasiSvp
          : verifikasiSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiSvp: freezed == statusVerifikasiSvp
          ? _value.statusVerifikasiSvp
          : statusVerifikasiSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiSvp: freezed == labelVerifikasiSvp
          ? _value.labelVerifikasiSvp
          : labelVerifikasiSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorSvp: freezed == usernameVerifikatorSvp
          ? _value.usernameVerifikatorSvp
          : usernameVerifikatorSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorSvp: freezed == namaVerifikatorSvp
          ? _value.namaVerifikatorSvp
          : namaVerifikatorSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiEvp: freezed == verifikasiEvp
          ? _value.verifikasiEvp
          : verifikasiEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiEvp: freezed == statusVerifikasiEvp
          ? _value.statusVerifikasiEvp
          : statusVerifikasiEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiEvp: freezed == labelVerifikasiEvp
          ? _value.labelVerifikasiEvp
          : labelVerifikasiEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorEvp: freezed == usernameVerifikatorEvp
          ? _value.usernameVerifikatorEvp
          : usernameVerifikatorEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorEvp: freezed == namaVerifikatorEvp
          ? _value.namaVerifikatorEvp
          : namaVerifikatorEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as dynamic,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusParkInvoice: freezed == statusParkInvoice
          ? _value.statusParkInvoice
          : statusParkInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelParkInvoice: freezed == labelParkInvoice
          ? _value.labelParkInvoice
          : labelParkInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      milestones: freezed == milestones
          ? _value.milestones
          : milestones // ignore: cast_nullable_to_non_nullable
              as List<MilestoneResponse>?,
      canVerify: freezed == canVerify
          ? _value.canVerify
          : canVerify // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParkInvoiceItemResponseImplCopyWith<$Res>
    implements $ParkInvoiceItemResponseCopyWith<$Res> {
  factory _$$ParkInvoiceItemResponseImplCopyWith(
          _$ParkInvoiceItemResponseImpl value,
          $Res Function(_$ParkInvoiceItemResponseImpl) then) =
      __$$ParkInvoiceItemResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') dynamic id,
      @JsonKey(name: 'status_input') dynamic statusInput,
      @JsonKey(name: 'jenis_kontrak') dynamic jenisKontrak,
      @JsonKey(name: 'divisi_user') dynamic divisiUser,
      @JsonKey(name: 'divisi_kode') dynamic divisiKode,
      @JsonKey(name: 'nama_divisi') dynamic namaDivisi,
      @JsonKey(name: 'no_spk') dynamic noSpk,
      @JsonKey(name: 'no_bap') dynamic noBap,
      @JsonKey(name: 'nama_perusahaan') dynamic namaPerusahaan,
      @JsonKey(name: 'id_pengendalian_subkon') dynamic idPengendalianSubkon,
      @JsonKey(name: 'id_lelang') dynamic idLelang,
      @JsonKey(name: 'urutan') dynamic urutan,
      @JsonKey(name: 'kelengkapan_partner') dynamic kelengkapanPartner,
      @JsonKey(name: 'status_kelengkapan_partner')
      dynamic statusKelengkapanPartner,
      @JsonKey(name: 'kelengkapan_sam') dynamic kelengkapanSam,
      @JsonKey(name: 'status_kelengkapan_sam') dynamic statusKelengkapanSam,
      @JsonKey(name: 'kelengkapan_kapro') dynamic kelengkapanKapro,
      @JsonKey(name: 'status_kelengkapan_kapro') dynamic statusKelengkapanKapro,
      @JsonKey(name: 'verifikasi_operasi') dynamic verifikasiOperasi,
      @JsonKey(name: 'status_verifikasi_operasi')
      dynamic statusVerifikasiOperasi,
      @JsonKey(name: 'label_verifikasi_operasi') dynamic labelVerifikasiOperasi,
      @JsonKey(name: 'username_verifikator_operasi')
      dynamic usernameVerifikatorOperasi,
      @JsonKey(name: 'nama_verifikator_operasi') dynamic namaVerifikatorOperasi,
      @JsonKey(name: 'verifikasi_procurement') dynamic verifikasiProcurement,
      @JsonKey(name: 'status_verifikasi_procurement')
      dynamic statusVerifikasiProcurement,
      @JsonKey(name: 'label_verifikasi_procurement')
      dynamic labelVerifikasiProcurement,
      @JsonKey(name: 'username_verifikator_procurement')
      dynamic usernameVerifikatorProcurement,
      @JsonKey(name: 'nama_verifikator_procurement')
      dynamic namaVerifikatorProcurement,
      @JsonKey(name: 'verifikasi_keuangan') dynamic verifikasiKeuangan,
      @JsonKey(name: 'status_verifikasi_keuangan')
      dynamic statusVerifikasiKeuangan,
      @JsonKey(name: 'label_verifikasi_keuangan')
      dynamic labelVerifikasiKeuangan,
      @JsonKey(name: 'username_verifikator_keuangan')
      dynamic usernameVerifikatorKeuangan,
      @JsonKey(name: 'nama_verifikator_keuangan')
      dynamic namaVerifikatorKeuangan,
      @JsonKey(name: 'verifikasi_svp') dynamic verifikasiSvp,
      @JsonKey(name: 'status_verifikasi_svp') dynamic statusVerifikasiSvp,
      @JsonKey(name: 'label_verifikasi_svp') dynamic labelVerifikasiSvp,
      @JsonKey(name: 'username_verifikator_svp') dynamic usernameVerifikatorSvp,
      @JsonKey(name: 'nama_verifikator_svp') dynamic namaVerifikatorSvp,
      @JsonKey(name: 'verifikasi_evp') dynamic verifikasiEvp,
      @JsonKey(name: 'status_verifikasi_evp') dynamic statusVerifikasiEvp,
      @JsonKey(name: 'label_verifikasi_evp') dynamic labelVerifikasiEvp,
      @JsonKey(name: 'username_verifikator_evp') dynamic usernameVerifikatorEvp,
      @JsonKey(name: 'nama_verifikator_evp') dynamic namaVerifikatorEvp,
      @JsonKey(name: 'nama_proyek') dynamic namaProyek,
      @JsonKey(name: 'nilai') dynamic nilai,
      @JsonKey(name: 'status_park_invoice') dynamic statusParkInvoice,
      @JsonKey(name: 'label_park_invoice') dynamic labelParkInvoice,
      @JsonKey(name: 'milestones') List<MilestoneResponse>? milestones,
      @JsonKey(name: 'can_verify') dynamic canVerify});
}

/// @nodoc
class __$$ParkInvoiceItemResponseImplCopyWithImpl<$Res>
    extends _$ParkInvoiceItemResponseCopyWithImpl<$Res,
        _$ParkInvoiceItemResponseImpl>
    implements _$$ParkInvoiceItemResponseImplCopyWith<$Res> {
  __$$ParkInvoiceItemResponseImplCopyWithImpl(
      _$ParkInvoiceItemResponseImpl _value,
      $Res Function(_$ParkInvoiceItemResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParkInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? statusInput = freezed,
    Object? jenisKontrak = freezed,
    Object? divisiUser = freezed,
    Object? divisiKode = freezed,
    Object? namaDivisi = freezed,
    Object? noSpk = freezed,
    Object? noBap = freezed,
    Object? namaPerusahaan = freezed,
    Object? idPengendalianSubkon = freezed,
    Object? idLelang = freezed,
    Object? urutan = freezed,
    Object? kelengkapanPartner = freezed,
    Object? statusKelengkapanPartner = freezed,
    Object? kelengkapanSam = freezed,
    Object? statusKelengkapanSam = freezed,
    Object? kelengkapanKapro = freezed,
    Object? statusKelengkapanKapro = freezed,
    Object? verifikasiOperasi = freezed,
    Object? statusVerifikasiOperasi = freezed,
    Object? labelVerifikasiOperasi = freezed,
    Object? usernameVerifikatorOperasi = freezed,
    Object? namaVerifikatorOperasi = freezed,
    Object? verifikasiProcurement = freezed,
    Object? statusVerifikasiProcurement = freezed,
    Object? labelVerifikasiProcurement = freezed,
    Object? usernameVerifikatorProcurement = freezed,
    Object? namaVerifikatorProcurement = freezed,
    Object? verifikasiKeuangan = freezed,
    Object? statusVerifikasiKeuangan = freezed,
    Object? labelVerifikasiKeuangan = freezed,
    Object? usernameVerifikatorKeuangan = freezed,
    Object? namaVerifikatorKeuangan = freezed,
    Object? verifikasiSvp = freezed,
    Object? statusVerifikasiSvp = freezed,
    Object? labelVerifikasiSvp = freezed,
    Object? usernameVerifikatorSvp = freezed,
    Object? namaVerifikatorSvp = freezed,
    Object? verifikasiEvp = freezed,
    Object? statusVerifikasiEvp = freezed,
    Object? labelVerifikasiEvp = freezed,
    Object? usernameVerifikatorEvp = freezed,
    Object? namaVerifikatorEvp = freezed,
    Object? namaProyek = freezed,
    Object? nilai = freezed,
    Object? statusParkInvoice = freezed,
    Object? labelParkInvoice = freezed,
    Object? milestones = freezed,
    Object? canVerify = freezed,
  }) {
    return _then(_$ParkInvoiceItemResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusInput: freezed == statusInput
          ? _value.statusInput
          : statusInput // ignore: cast_nullable_to_non_nullable
              as dynamic,
      jenisKontrak: freezed == jenisKontrak
          ? _value.jenisKontrak
          : jenisKontrak // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiUser: freezed == divisiUser
          ? _value.divisiUser
          : divisiUser // ignore: cast_nullable_to_non_nullable
              as dynamic,
      divisiKode: freezed == divisiKode
          ? _value.divisiKode
          : divisiKode // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaDivisi: freezed == namaDivisi
          ? _value.namaDivisi
          : namaDivisi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      noSpk: freezed == noSpk
          ? _value.noSpk
          : noSpk // ignore: cast_nullable_to_non_nullable
              as dynamic,
      noBap: freezed == noBap
          ? _value.noBap
          : noBap // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaPerusahaan: freezed == namaPerusahaan
          ? _value.namaPerusahaan
          : namaPerusahaan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      idPengendalianSubkon: freezed == idPengendalianSubkon
          ? _value.idPengendalianSubkon
          : idPengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as dynamic,
      idLelang: freezed == idLelang
          ? _value.idLelang
          : idLelang // ignore: cast_nullable_to_non_nullable
              as dynamic,
      urutan: freezed == urutan
          ? _value.urutan
          : urutan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanPartner: freezed == kelengkapanPartner
          ? _value.kelengkapanPartner
          : kelengkapanPartner // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusKelengkapanPartner: freezed == statusKelengkapanPartner
          ? _value.statusKelengkapanPartner
          : statusKelengkapanPartner // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanSam: freezed == kelengkapanSam
          ? _value.kelengkapanSam
          : kelengkapanSam // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusKelengkapanSam: freezed == statusKelengkapanSam
          ? _value.statusKelengkapanSam
          : statusKelengkapanSam // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanKapro: freezed == kelengkapanKapro
          ? _value.kelengkapanKapro
          : kelengkapanKapro // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusKelengkapanKapro: freezed == statusKelengkapanKapro
          ? _value.statusKelengkapanKapro
          : statusKelengkapanKapro // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiOperasi: freezed == verifikasiOperasi
          ? _value.verifikasiOperasi
          : verifikasiOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiOperasi: freezed == statusVerifikasiOperasi
          ? _value.statusVerifikasiOperasi
          : statusVerifikasiOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiOperasi: freezed == labelVerifikasiOperasi
          ? _value.labelVerifikasiOperasi
          : labelVerifikasiOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorOperasi: freezed == usernameVerifikatorOperasi
          ? _value.usernameVerifikatorOperasi
          : usernameVerifikatorOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorOperasi: freezed == namaVerifikatorOperasi
          ? _value.namaVerifikatorOperasi
          : namaVerifikatorOperasi // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiProcurement: freezed == verifikasiProcurement
          ? _value.verifikasiProcurement
          : verifikasiProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiProcurement: freezed == statusVerifikasiProcurement
          ? _value.statusVerifikasiProcurement
          : statusVerifikasiProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiProcurement: freezed == labelVerifikasiProcurement
          ? _value.labelVerifikasiProcurement
          : labelVerifikasiProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorProcurement: freezed == usernameVerifikatorProcurement
          ? _value.usernameVerifikatorProcurement
          : usernameVerifikatorProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorProcurement: freezed == namaVerifikatorProcurement
          ? _value.namaVerifikatorProcurement
          : namaVerifikatorProcurement // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiKeuangan: freezed == verifikasiKeuangan
          ? _value.verifikasiKeuangan
          : verifikasiKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiKeuangan: freezed == statusVerifikasiKeuangan
          ? _value.statusVerifikasiKeuangan
          : statusVerifikasiKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiKeuangan: freezed == labelVerifikasiKeuangan
          ? _value.labelVerifikasiKeuangan
          : labelVerifikasiKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorKeuangan: freezed == usernameVerifikatorKeuangan
          ? _value.usernameVerifikatorKeuangan
          : usernameVerifikatorKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorKeuangan: freezed == namaVerifikatorKeuangan
          ? _value.namaVerifikatorKeuangan
          : namaVerifikatorKeuangan // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiSvp: freezed == verifikasiSvp
          ? _value.verifikasiSvp
          : verifikasiSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiSvp: freezed == statusVerifikasiSvp
          ? _value.statusVerifikasiSvp
          : statusVerifikasiSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiSvp: freezed == labelVerifikasiSvp
          ? _value.labelVerifikasiSvp
          : labelVerifikasiSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorSvp: freezed == usernameVerifikatorSvp
          ? _value.usernameVerifikatorSvp
          : usernameVerifikatorSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorSvp: freezed == namaVerifikatorSvp
          ? _value.namaVerifikatorSvp
          : namaVerifikatorSvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikasiEvp: freezed == verifikasiEvp
          ? _value.verifikasiEvp
          : verifikasiEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusVerifikasiEvp: freezed == statusVerifikasiEvp
          ? _value.statusVerifikasiEvp
          : statusVerifikasiEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelVerifikasiEvp: freezed == labelVerifikasiEvp
          ? _value.labelVerifikasiEvp
          : labelVerifikasiEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      usernameVerifikatorEvp: freezed == usernameVerifikatorEvp
          ? _value.usernameVerifikatorEvp
          : usernameVerifikatorEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaVerifikatorEvp: freezed == namaVerifikatorEvp
          ? _value.namaVerifikatorEvp
          : namaVerifikatorEvp // ignore: cast_nullable_to_non_nullable
              as dynamic,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as dynamic,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as dynamic,
      statusParkInvoice: freezed == statusParkInvoice
          ? _value.statusParkInvoice
          : statusParkInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      labelParkInvoice: freezed == labelParkInvoice
          ? _value.labelParkInvoice
          : labelParkInvoice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      milestones: freezed == milestones
          ? _value._milestones
          : milestones // ignore: cast_nullable_to_non_nullable
              as List<MilestoneResponse>?,
      canVerify: freezed == canVerify
          ? _value.canVerify
          : canVerify // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkInvoiceItemResponseImpl implements _ParkInvoiceItemResponse {
  const _$ParkInvoiceItemResponseImpl(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'status_input') this.statusInput,
      @JsonKey(name: 'jenis_kontrak') this.jenisKontrak,
      @JsonKey(name: 'divisi_user') this.divisiUser,
      @JsonKey(name: 'divisi_kode') this.divisiKode,
      @JsonKey(name: 'nama_divisi') this.namaDivisi,
      @JsonKey(name: 'no_spk') this.noSpk,
      @JsonKey(name: 'no_bap') this.noBap,
      @JsonKey(name: 'nama_perusahaan') this.namaPerusahaan,
      @JsonKey(name: 'id_pengendalian_subkon') this.idPengendalianSubkon,
      @JsonKey(name: 'id_lelang') this.idLelang,
      @JsonKey(name: 'urutan') this.urutan,
      @JsonKey(name: 'kelengkapan_partner') this.kelengkapanPartner,
      @JsonKey(name: 'status_kelengkapan_partner')
      this.statusKelengkapanPartner,
      @JsonKey(name: 'kelengkapan_sam') this.kelengkapanSam,
      @JsonKey(name: 'status_kelengkapan_sam') this.statusKelengkapanSam,
      @JsonKey(name: 'kelengkapan_kapro') this.kelengkapanKapro,
      @JsonKey(name: 'status_kelengkapan_kapro') this.statusKelengkapanKapro,
      @JsonKey(name: 'verifikasi_operasi') this.verifikasiOperasi,
      @JsonKey(name: 'status_verifikasi_operasi') this.statusVerifikasiOperasi,
      @JsonKey(name: 'label_verifikasi_operasi') this.labelVerifikasiOperasi,
      @JsonKey(name: 'username_verifikator_operasi')
      this.usernameVerifikatorOperasi,
      @JsonKey(name: 'nama_verifikator_operasi') this.namaVerifikatorOperasi,
      @JsonKey(name: 'verifikasi_procurement') this.verifikasiProcurement,
      @JsonKey(name: 'status_verifikasi_procurement')
      this.statusVerifikasiProcurement,
      @JsonKey(name: 'label_verifikasi_procurement')
      this.labelVerifikasiProcurement,
      @JsonKey(name: 'username_verifikator_procurement')
      this.usernameVerifikatorProcurement,
      @JsonKey(name: 'nama_verifikator_procurement')
      this.namaVerifikatorProcurement,
      @JsonKey(name: 'verifikasi_keuangan') this.verifikasiKeuangan,
      @JsonKey(name: 'status_verifikasi_keuangan')
      this.statusVerifikasiKeuangan,
      @JsonKey(name: 'label_verifikasi_keuangan') this.labelVerifikasiKeuangan,
      @JsonKey(name: 'username_verifikator_keuangan')
      this.usernameVerifikatorKeuangan,
      @JsonKey(name: 'nama_verifikator_keuangan') this.namaVerifikatorKeuangan,
      @JsonKey(name: 'verifikasi_svp') this.verifikasiSvp,
      @JsonKey(name: 'status_verifikasi_svp') this.statusVerifikasiSvp,
      @JsonKey(name: 'label_verifikasi_svp') this.labelVerifikasiSvp,
      @JsonKey(name: 'username_verifikator_svp') this.usernameVerifikatorSvp,
      @JsonKey(name: 'nama_verifikator_svp') this.namaVerifikatorSvp,
      @JsonKey(name: 'verifikasi_evp') this.verifikasiEvp,
      @JsonKey(name: 'status_verifikasi_evp') this.statusVerifikasiEvp,
      @JsonKey(name: 'label_verifikasi_evp') this.labelVerifikasiEvp,
      @JsonKey(name: 'username_verifikator_evp') this.usernameVerifikatorEvp,
      @JsonKey(name: 'nama_verifikator_evp') this.namaVerifikatorEvp,
      @JsonKey(name: 'nama_proyek') this.namaProyek,
      @JsonKey(name: 'nilai') this.nilai,
      @JsonKey(name: 'status_park_invoice') this.statusParkInvoice,
      @JsonKey(name: 'label_park_invoice') this.labelParkInvoice,
      @JsonKey(name: 'milestones') final List<MilestoneResponse>? milestones,
      @JsonKey(name: 'can_verify') this.canVerify})
      : _milestones = milestones;

  factory _$ParkInvoiceItemResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkInvoiceItemResponseImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final dynamic id;
  @override
  @JsonKey(name: 'status_input')
  final dynamic statusInput;
  @override
  @JsonKey(name: 'jenis_kontrak')
  final dynamic jenisKontrak;
  @override
  @JsonKey(name: 'divisi_user')
  final dynamic divisiUser;
  @override
  @JsonKey(name: 'divisi_kode')
  final dynamic divisiKode;
  @override
  @JsonKey(name: 'nama_divisi')
  final dynamic namaDivisi;
  @override
  @JsonKey(name: 'no_spk')
  final dynamic noSpk;
  @override
  @JsonKey(name: 'no_bap')
  final dynamic noBap;
  @override
  @JsonKey(name: 'nama_perusahaan')
  final dynamic namaPerusahaan;
  @override
  @JsonKey(name: 'id_pengendalian_subkon')
  final dynamic idPengendalianSubkon;
  @override
  @JsonKey(name: 'id_lelang')
  final dynamic idLelang;
  @override
  @JsonKey(name: 'urutan')
  final dynamic urutan;
  @override
  @JsonKey(name: 'kelengkapan_partner')
  final dynamic kelengkapanPartner;
  @override
  @JsonKey(name: 'status_kelengkapan_partner')
  final dynamic statusKelengkapanPartner;
  @override
  @JsonKey(name: 'kelengkapan_sam')
  final dynamic kelengkapanSam;
  @override
  @JsonKey(name: 'status_kelengkapan_sam')
  final dynamic statusKelengkapanSam;
  @override
  @JsonKey(name: 'kelengkapan_kapro')
  final dynamic kelengkapanKapro;
  @override
  @JsonKey(name: 'status_kelengkapan_kapro')
  final dynamic statusKelengkapanKapro;
  @override
  @JsonKey(name: 'verifikasi_operasi')
  final dynamic verifikasiOperasi;
  @override
  @JsonKey(name: 'status_verifikasi_operasi')
  final dynamic statusVerifikasiOperasi;
  @override
  @JsonKey(name: 'label_verifikasi_operasi')
  final dynamic labelVerifikasiOperasi;
  @override
  @JsonKey(name: 'username_verifikator_operasi')
  final dynamic usernameVerifikatorOperasi;
  @override
  @JsonKey(name: 'nama_verifikator_operasi')
  final dynamic namaVerifikatorOperasi;
  @override
  @JsonKey(name: 'verifikasi_procurement')
  final dynamic verifikasiProcurement;
  @override
  @JsonKey(name: 'status_verifikasi_procurement')
  final dynamic statusVerifikasiProcurement;
  @override
  @JsonKey(name: 'label_verifikasi_procurement')
  final dynamic labelVerifikasiProcurement;
  @override
  @JsonKey(name: 'username_verifikator_procurement')
  final dynamic usernameVerifikatorProcurement;
  @override
  @JsonKey(name: 'nama_verifikator_procurement')
  final dynamic namaVerifikatorProcurement;
  @override
  @JsonKey(name: 'verifikasi_keuangan')
  final dynamic verifikasiKeuangan;
  @override
  @JsonKey(name: 'status_verifikasi_keuangan')
  final dynamic statusVerifikasiKeuangan;
  @override
  @JsonKey(name: 'label_verifikasi_keuangan')
  final dynamic labelVerifikasiKeuangan;
  @override
  @JsonKey(name: 'username_verifikator_keuangan')
  final dynamic usernameVerifikatorKeuangan;
  @override
  @JsonKey(name: 'nama_verifikator_keuangan')
  final dynamic namaVerifikatorKeuangan;
  @override
  @JsonKey(name: 'verifikasi_svp')
  final dynamic verifikasiSvp;
  @override
  @JsonKey(name: 'status_verifikasi_svp')
  final dynamic statusVerifikasiSvp;
  @override
  @JsonKey(name: 'label_verifikasi_svp')
  final dynamic labelVerifikasiSvp;
  @override
  @JsonKey(name: 'username_verifikator_svp')
  final dynamic usernameVerifikatorSvp;
  @override
  @JsonKey(name: 'nama_verifikator_svp')
  final dynamic namaVerifikatorSvp;
  @override
  @JsonKey(name: 'verifikasi_evp')
  final dynamic verifikasiEvp;
  @override
  @JsonKey(name: 'status_verifikasi_evp')
  final dynamic statusVerifikasiEvp;
  @override
  @JsonKey(name: 'label_verifikasi_evp')
  final dynamic labelVerifikasiEvp;
  @override
  @JsonKey(name: 'username_verifikator_evp')
  final dynamic usernameVerifikatorEvp;
  @override
  @JsonKey(name: 'nama_verifikator_evp')
  final dynamic namaVerifikatorEvp;
  @override
  @JsonKey(name: 'nama_proyek')
  final dynamic namaProyek;
  @override
  @JsonKey(name: 'nilai')
  final dynamic nilai;
  @override
  @JsonKey(name: 'status_park_invoice')
  final dynamic statusParkInvoice;
  @override
  @JsonKey(name: 'label_park_invoice')
  final dynamic labelParkInvoice;
  final List<MilestoneResponse>? _milestones;
  @override
  @JsonKey(name: 'milestones')
  List<MilestoneResponse>? get milestones {
    final value = _milestones;
    if (value == null) return null;
    if (_milestones is EqualUnmodifiableListView) return _milestones;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'can_verify')
  final dynamic canVerify;

  @override
  String toString() {
    return 'ParkInvoiceItemResponse(id: $id, statusInput: $statusInput, jenisKontrak: $jenisKontrak, divisiUser: $divisiUser, divisiKode: $divisiKode, namaDivisi: $namaDivisi, noSpk: $noSpk, noBap: $noBap, namaPerusahaan: $namaPerusahaan, idPengendalianSubkon: $idPengendalianSubkon, idLelang: $idLelang, urutan: $urutan, kelengkapanPartner: $kelengkapanPartner, statusKelengkapanPartner: $statusKelengkapanPartner, kelengkapanSam: $kelengkapanSam, statusKelengkapanSam: $statusKelengkapanSam, kelengkapanKapro: $kelengkapanKapro, statusKelengkapanKapro: $statusKelengkapanKapro, verifikasiOperasi: $verifikasiOperasi, statusVerifikasiOperasi: $statusVerifikasiOperasi, labelVerifikasiOperasi: $labelVerifikasiOperasi, usernameVerifikatorOperasi: $usernameVerifikatorOperasi, namaVerifikatorOperasi: $namaVerifikatorOperasi, verifikasiProcurement: $verifikasiProcurement, statusVerifikasiProcurement: $statusVerifikasiProcurement, labelVerifikasiProcurement: $labelVerifikasiProcurement, usernameVerifikatorProcurement: $usernameVerifikatorProcurement, namaVerifikatorProcurement: $namaVerifikatorProcurement, verifikasiKeuangan: $verifikasiKeuangan, statusVerifikasiKeuangan: $statusVerifikasiKeuangan, labelVerifikasiKeuangan: $labelVerifikasiKeuangan, usernameVerifikatorKeuangan: $usernameVerifikatorKeuangan, namaVerifikatorKeuangan: $namaVerifikatorKeuangan, verifikasiSvp: $verifikasiSvp, statusVerifikasiSvp: $statusVerifikasiSvp, labelVerifikasiSvp: $labelVerifikasiSvp, usernameVerifikatorSvp: $usernameVerifikatorSvp, namaVerifikatorSvp: $namaVerifikatorSvp, verifikasiEvp: $verifikasiEvp, statusVerifikasiEvp: $statusVerifikasiEvp, labelVerifikasiEvp: $labelVerifikasiEvp, usernameVerifikatorEvp: $usernameVerifikatorEvp, namaVerifikatorEvp: $namaVerifikatorEvp, namaProyek: $namaProyek, nilai: $nilai, statusParkInvoice: $statusParkInvoice, labelParkInvoice: $labelParkInvoice, milestones: $milestones, canVerify: $canVerify)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkInvoiceItemResponseImpl &&
            const DeepCollectionEquality().equals(other.id, id) &&
            const DeepCollectionEquality()
                .equals(other.statusInput, statusInput) &&
            const DeepCollectionEquality()
                .equals(other.jenisKontrak, jenisKontrak) &&
            const DeepCollectionEquality()
                .equals(other.divisiUser, divisiUser) &&
            const DeepCollectionEquality()
                .equals(other.divisiKode, divisiKode) &&
            const DeepCollectionEquality()
                .equals(other.namaDivisi, namaDivisi) &&
            const DeepCollectionEquality().equals(other.noSpk, noSpk) &&
            const DeepCollectionEquality().equals(other.noBap, noBap) &&
            const DeepCollectionEquality()
                .equals(other.namaPerusahaan, namaPerusahaan) &&
            const DeepCollectionEquality()
                .equals(other.idPengendalianSubkon, idPengendalianSubkon) &&
            const DeepCollectionEquality().equals(other.idLelang, idLelang) &&
            const DeepCollectionEquality().equals(other.urutan, urutan) &&
            const DeepCollectionEquality()
                .equals(other.kelengkapanPartner, kelengkapanPartner) &&
            const DeepCollectionEquality().equals(
                other.statusKelengkapanPartner, statusKelengkapanPartner) &&
            const DeepCollectionEquality()
                .equals(other.kelengkapanSam, kelengkapanSam) &&
            const DeepCollectionEquality()
                .equals(other.statusKelengkapanSam, statusKelengkapanSam) &&
            const DeepCollectionEquality()
                .equals(other.kelengkapanKapro, kelengkapanKapro) &&
            const DeepCollectionEquality()
                .equals(other.statusKelengkapanKapro, statusKelengkapanKapro) &&
            const DeepCollectionEquality()
                .equals(other.verifikasiOperasi, verifikasiOperasi) &&
            const DeepCollectionEquality().equals(
                other.statusVerifikasiOperasi, statusVerifikasiOperasi) &&
            const DeepCollectionEquality()
                .equals(other.labelVerifikasiOperasi, labelVerifikasiOperasi) &&
            const DeepCollectionEquality().equals(
                other.usernameVerifikatorOperasi, usernameVerifikatorOperasi) &&
            const DeepCollectionEquality()
                .equals(other.namaVerifikatorOperasi, namaVerifikatorOperasi) &&
            const DeepCollectionEquality()
                .equals(other.verifikasiProcurement, verifikasiProcurement) &&
            const DeepCollectionEquality().equals(
                other.statusVerifikasiProcurement,
                statusVerifikasiProcurement) &&
            const DeepCollectionEquality().equals(
                other.labelVerifikasiProcurement, labelVerifikasiProcurement) &&
            const DeepCollectionEquality().equals(
                other.usernameVerifikatorProcurement,
                usernameVerifikatorProcurement) &&
            const DeepCollectionEquality().equals(
                other.namaVerifikatorProcurement, namaVerifikatorProcurement) &&
            const DeepCollectionEquality()
                .equals(other.verifikasiKeuangan, verifikasiKeuangan) &&
            const DeepCollectionEquality().equals(
                other.statusVerifikasiKeuangan, statusVerifikasiKeuangan) &&
            const DeepCollectionEquality().equals(
                other.labelVerifikasiKeuangan, labelVerifikasiKeuangan) &&
            const DeepCollectionEquality().equals(
                other.usernameVerifikatorKeuangan,
                usernameVerifikatorKeuangan) &&
            const DeepCollectionEquality().equals(
                other.namaVerifikatorKeuangan, namaVerifikatorKeuangan) &&
            const DeepCollectionEquality()
                .equals(other.verifikasiSvp, verifikasiSvp) &&
            const DeepCollectionEquality()
                .equals(other.statusVerifikasiSvp, statusVerifikasiSvp) &&
            const DeepCollectionEquality()
                .equals(other.labelVerifikasiSvp, labelVerifikasiSvp) &&
            const DeepCollectionEquality()
                .equals(other.usernameVerifikatorSvp, usernameVerifikatorSvp) &&
            const DeepCollectionEquality()
                .equals(other.namaVerifikatorSvp, namaVerifikatorSvp) &&
            const DeepCollectionEquality()
                .equals(other.verifikasiEvp, verifikasiEvp) &&
            const DeepCollectionEquality()
                .equals(other.statusVerifikasiEvp, statusVerifikasiEvp) &&
            const DeepCollectionEquality()
                .equals(other.labelVerifikasiEvp, labelVerifikasiEvp) &&
            const DeepCollectionEquality()
                .equals(other.usernameVerifikatorEvp, usernameVerifikatorEvp) &&
            const DeepCollectionEquality()
                .equals(other.namaVerifikatorEvp, namaVerifikatorEvp) &&
            const DeepCollectionEquality().equals(other.namaProyek, namaProyek) &&
            const DeepCollectionEquality().equals(other.nilai, nilai) &&
            const DeepCollectionEquality().equals(other.statusParkInvoice, statusParkInvoice) &&
            const DeepCollectionEquality().equals(other.labelParkInvoice, labelParkInvoice) &&
            const DeepCollectionEquality().equals(other._milestones, _milestones) &&
            const DeepCollectionEquality().equals(other.canVerify, canVerify));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(id),
        const DeepCollectionEquality().hash(statusInput),
        const DeepCollectionEquality().hash(jenisKontrak),
        const DeepCollectionEquality().hash(divisiUser),
        const DeepCollectionEquality().hash(divisiKode),
        const DeepCollectionEquality().hash(namaDivisi),
        const DeepCollectionEquality().hash(noSpk),
        const DeepCollectionEquality().hash(noBap),
        const DeepCollectionEquality().hash(namaPerusahaan),
        const DeepCollectionEquality().hash(idPengendalianSubkon),
        const DeepCollectionEquality().hash(idLelang),
        const DeepCollectionEquality().hash(urutan),
        const DeepCollectionEquality().hash(kelengkapanPartner),
        const DeepCollectionEquality().hash(statusKelengkapanPartner),
        const DeepCollectionEquality().hash(kelengkapanSam),
        const DeepCollectionEquality().hash(statusKelengkapanSam),
        const DeepCollectionEquality().hash(kelengkapanKapro),
        const DeepCollectionEquality().hash(statusKelengkapanKapro),
        const DeepCollectionEquality().hash(verifikasiOperasi),
        const DeepCollectionEquality().hash(statusVerifikasiOperasi),
        const DeepCollectionEquality().hash(labelVerifikasiOperasi),
        const DeepCollectionEquality().hash(usernameVerifikatorOperasi),
        const DeepCollectionEquality().hash(namaVerifikatorOperasi),
        const DeepCollectionEquality().hash(verifikasiProcurement),
        const DeepCollectionEquality().hash(statusVerifikasiProcurement),
        const DeepCollectionEquality().hash(labelVerifikasiProcurement),
        const DeepCollectionEquality().hash(usernameVerifikatorProcurement),
        const DeepCollectionEquality().hash(namaVerifikatorProcurement),
        const DeepCollectionEquality().hash(verifikasiKeuangan),
        const DeepCollectionEquality().hash(statusVerifikasiKeuangan),
        const DeepCollectionEquality().hash(labelVerifikasiKeuangan),
        const DeepCollectionEquality().hash(usernameVerifikatorKeuangan),
        const DeepCollectionEquality().hash(namaVerifikatorKeuangan),
        const DeepCollectionEquality().hash(verifikasiSvp),
        const DeepCollectionEquality().hash(statusVerifikasiSvp),
        const DeepCollectionEquality().hash(labelVerifikasiSvp),
        const DeepCollectionEquality().hash(usernameVerifikatorSvp),
        const DeepCollectionEquality().hash(namaVerifikatorSvp),
        const DeepCollectionEquality().hash(verifikasiEvp),
        const DeepCollectionEquality().hash(statusVerifikasiEvp),
        const DeepCollectionEquality().hash(labelVerifikasiEvp),
        const DeepCollectionEquality().hash(usernameVerifikatorEvp),
        const DeepCollectionEquality().hash(namaVerifikatorEvp),
        const DeepCollectionEquality().hash(namaProyek),
        const DeepCollectionEquality().hash(nilai),
        const DeepCollectionEquality().hash(statusParkInvoice),
        const DeepCollectionEquality().hash(labelParkInvoice),
        const DeepCollectionEquality().hash(_milestones),
        const DeepCollectionEquality().hash(canVerify)
      ]);

  /// Create a copy of ParkInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkInvoiceItemResponseImplCopyWith<_$ParkInvoiceItemResponseImpl>
      get copyWith => __$$ParkInvoiceItemResponseImplCopyWithImpl<
          _$ParkInvoiceItemResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkInvoiceItemResponseImplToJson(
      this,
    );
  }
}

abstract class _ParkInvoiceItemResponse implements ParkInvoiceItemResponse {
  const factory _ParkInvoiceItemResponse(
      {@JsonKey(name: 'id') final dynamic id,
      @JsonKey(name: 'status_input') final dynamic statusInput,
      @JsonKey(name: 'jenis_kontrak') final dynamic jenisKontrak,
      @JsonKey(name: 'divisi_user') final dynamic divisiUser,
      @JsonKey(name: 'divisi_kode') final dynamic divisiKode,
      @JsonKey(name: 'nama_divisi') final dynamic namaDivisi,
      @JsonKey(name: 'no_spk') final dynamic noSpk,
      @JsonKey(name: 'no_bap') final dynamic noBap,
      @JsonKey(name: 'nama_perusahaan') final dynamic namaPerusahaan,
      @JsonKey(name: 'id_pengendalian_subkon')
      final dynamic idPengendalianSubkon,
      @JsonKey(name: 'id_lelang') final dynamic idLelang,
      @JsonKey(name: 'urutan') final dynamic urutan,
      @JsonKey(name: 'kelengkapan_partner') final dynamic kelengkapanPartner,
      @JsonKey(name: 'status_kelengkapan_partner')
      final dynamic statusKelengkapanPartner,
      @JsonKey(name: 'kelengkapan_sam') final dynamic kelengkapanSam,
      @JsonKey(name: 'status_kelengkapan_sam')
      final dynamic statusKelengkapanSam,
      @JsonKey(name: 'kelengkapan_kapro') final dynamic kelengkapanKapro,
      @JsonKey(name: 'status_kelengkapan_kapro')
      final dynamic statusKelengkapanKapro,
      @JsonKey(name: 'verifikasi_operasi') final dynamic verifikasiOperasi,
      @JsonKey(name: 'status_verifikasi_operasi')
      final dynamic statusVerifikasiOperasi,
      @JsonKey(name: 'label_verifikasi_operasi')
      final dynamic labelVerifikasiOperasi,
      @JsonKey(name: 'username_verifikator_operasi')
      final dynamic usernameVerifikatorOperasi,
      @JsonKey(name: 'nama_verifikator_operasi')
      final dynamic namaVerifikatorOperasi,
      @JsonKey(name: 'verifikasi_procurement')
      final dynamic verifikasiProcurement,
      @JsonKey(name: 'status_verifikasi_procurement')
      final dynamic statusVerifikasiProcurement,
      @JsonKey(name: 'label_verifikasi_procurement')
      final dynamic labelVerifikasiProcurement,
      @JsonKey(name: 'username_verifikator_procurement')
      final dynamic usernameVerifikatorProcurement,
      @JsonKey(name: 'nama_verifikator_procurement')
      final dynamic namaVerifikatorProcurement,
      @JsonKey(name: 'verifikasi_keuangan') final dynamic verifikasiKeuangan,
      @JsonKey(name: 'status_verifikasi_keuangan')
      final dynamic statusVerifikasiKeuangan,
      @JsonKey(name: 'label_verifikasi_keuangan')
      final dynamic labelVerifikasiKeuangan,
      @JsonKey(name: 'username_verifikator_keuangan')
      final dynamic usernameVerifikatorKeuangan,
      @JsonKey(name: 'nama_verifikator_keuangan')
      final dynamic namaVerifikatorKeuangan,
      @JsonKey(name: 'verifikasi_svp') final dynamic verifikasiSvp,
      @JsonKey(name: 'status_verifikasi_svp') final dynamic statusVerifikasiSvp,
      @JsonKey(name: 'label_verifikasi_svp') final dynamic labelVerifikasiSvp,
      @JsonKey(name: 'username_verifikator_svp')
      final dynamic usernameVerifikatorSvp,
      @JsonKey(name: 'nama_verifikator_svp') final dynamic namaVerifikatorSvp,
      @JsonKey(name: 'verifikasi_evp') final dynamic verifikasiEvp,
      @JsonKey(name: 'status_verifikasi_evp') final dynamic statusVerifikasiEvp,
      @JsonKey(name: 'label_verifikasi_evp') final dynamic labelVerifikasiEvp,
      @JsonKey(name: 'username_verifikator_evp')
      final dynamic usernameVerifikatorEvp,
      @JsonKey(name: 'nama_verifikator_evp') final dynamic namaVerifikatorEvp,
      @JsonKey(name: 'nama_proyek') final dynamic namaProyek,
      @JsonKey(name: 'nilai') final dynamic nilai,
      @JsonKey(name: 'status_park_invoice') final dynamic statusParkInvoice,
      @JsonKey(name: 'label_park_invoice') final dynamic labelParkInvoice,
      @JsonKey(name: 'milestones') final List<MilestoneResponse>? milestones,
      @JsonKey(name: 'can_verify')
      final dynamic canVerify}) = _$ParkInvoiceItemResponseImpl;

  factory _ParkInvoiceItemResponse.fromJson(Map<String, dynamic> json) =
      _$ParkInvoiceItemResponseImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  dynamic get id;
  @override
  @JsonKey(name: 'status_input')
  dynamic get statusInput;
  @override
  @JsonKey(name: 'jenis_kontrak')
  dynamic get jenisKontrak;
  @override
  @JsonKey(name: 'divisi_user')
  dynamic get divisiUser;
  @override
  @JsonKey(name: 'divisi_kode')
  dynamic get divisiKode;
  @override
  @JsonKey(name: 'nama_divisi')
  dynamic get namaDivisi;
  @override
  @JsonKey(name: 'no_spk')
  dynamic get noSpk;
  @override
  @JsonKey(name: 'no_bap')
  dynamic get noBap;
  @override
  @JsonKey(name: 'nama_perusahaan')
  dynamic get namaPerusahaan;
  @override
  @JsonKey(name: 'id_pengendalian_subkon')
  dynamic get idPengendalianSubkon;
  @override
  @JsonKey(name: 'id_lelang')
  dynamic get idLelang;
  @override
  @JsonKey(name: 'urutan')
  dynamic get urutan;
  @override
  @JsonKey(name: 'kelengkapan_partner')
  dynamic get kelengkapanPartner;
  @override
  @JsonKey(name: 'status_kelengkapan_partner')
  dynamic get statusKelengkapanPartner;
  @override
  @JsonKey(name: 'kelengkapan_sam')
  dynamic get kelengkapanSam;
  @override
  @JsonKey(name: 'status_kelengkapan_sam')
  dynamic get statusKelengkapanSam;
  @override
  @JsonKey(name: 'kelengkapan_kapro')
  dynamic get kelengkapanKapro;
  @override
  @JsonKey(name: 'status_kelengkapan_kapro')
  dynamic get statusKelengkapanKapro;
  @override
  @JsonKey(name: 'verifikasi_operasi')
  dynamic get verifikasiOperasi;
  @override
  @JsonKey(name: 'status_verifikasi_operasi')
  dynamic get statusVerifikasiOperasi;
  @override
  @JsonKey(name: 'label_verifikasi_operasi')
  dynamic get labelVerifikasiOperasi;
  @override
  @JsonKey(name: 'username_verifikator_operasi')
  dynamic get usernameVerifikatorOperasi;
  @override
  @JsonKey(name: 'nama_verifikator_operasi')
  dynamic get namaVerifikatorOperasi;
  @override
  @JsonKey(name: 'verifikasi_procurement')
  dynamic get verifikasiProcurement;
  @override
  @JsonKey(name: 'status_verifikasi_procurement')
  dynamic get statusVerifikasiProcurement;
  @override
  @JsonKey(name: 'label_verifikasi_procurement')
  dynamic get labelVerifikasiProcurement;
  @override
  @JsonKey(name: 'username_verifikator_procurement')
  dynamic get usernameVerifikatorProcurement;
  @override
  @JsonKey(name: 'nama_verifikator_procurement')
  dynamic get namaVerifikatorProcurement;
  @override
  @JsonKey(name: 'verifikasi_keuangan')
  dynamic get verifikasiKeuangan;
  @override
  @JsonKey(name: 'status_verifikasi_keuangan')
  dynamic get statusVerifikasiKeuangan;
  @override
  @JsonKey(name: 'label_verifikasi_keuangan')
  dynamic get labelVerifikasiKeuangan;
  @override
  @JsonKey(name: 'username_verifikator_keuangan')
  dynamic get usernameVerifikatorKeuangan;
  @override
  @JsonKey(name: 'nama_verifikator_keuangan')
  dynamic get namaVerifikatorKeuangan;
  @override
  @JsonKey(name: 'verifikasi_svp')
  dynamic get verifikasiSvp;
  @override
  @JsonKey(name: 'status_verifikasi_svp')
  dynamic get statusVerifikasiSvp;
  @override
  @JsonKey(name: 'label_verifikasi_svp')
  dynamic get labelVerifikasiSvp;
  @override
  @JsonKey(name: 'username_verifikator_svp')
  dynamic get usernameVerifikatorSvp;
  @override
  @JsonKey(name: 'nama_verifikator_svp')
  dynamic get namaVerifikatorSvp;
  @override
  @JsonKey(name: 'verifikasi_evp')
  dynamic get verifikasiEvp;
  @override
  @JsonKey(name: 'status_verifikasi_evp')
  dynamic get statusVerifikasiEvp;
  @override
  @JsonKey(name: 'label_verifikasi_evp')
  dynamic get labelVerifikasiEvp;
  @override
  @JsonKey(name: 'username_verifikator_evp')
  dynamic get usernameVerifikatorEvp;
  @override
  @JsonKey(name: 'nama_verifikator_evp')
  dynamic get namaVerifikatorEvp;
  @override
  @JsonKey(name: 'nama_proyek')
  dynamic get namaProyek;
  @override
  @JsonKey(name: 'nilai')
  dynamic get nilai;
  @override
  @JsonKey(name: 'status_park_invoice')
  dynamic get statusParkInvoice;
  @override
  @JsonKey(name: 'label_park_invoice')
  dynamic get labelParkInvoice;
  @override
  @JsonKey(name: 'milestones')
  List<MilestoneResponse>? get milestones;
  @override
  @JsonKey(name: 'can_verify')
  dynamic get canVerify;

  /// Create a copy of ParkInvoiceItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkInvoiceItemResponseImplCopyWith<_$ParkInvoiceItemResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MilestoneResponse _$MilestoneResponseFromJson(Map<String, dynamic> json) {
  return _MilestoneResponse.fromJson(json);
}

/// @nodoc
mixin _$MilestoneResponse {
  @JsonKey(name: 'label')
  dynamic get label => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  dynamic get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'posisi_saat_ini')
  dynamic get posisiSaatIni => throw _privateConstructorUsedError;

  /// Serializes this MilestoneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MilestoneResponseCopyWith<MilestoneResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MilestoneResponseCopyWith<$Res> {
  factory $MilestoneResponseCopyWith(
          MilestoneResponse value, $Res Function(MilestoneResponse) then) =
      _$MilestoneResponseCopyWithImpl<$Res, MilestoneResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'label') dynamic label,
      @JsonKey(name: 'status') dynamic status,
      @JsonKey(name: 'posisi_saat_ini') dynamic posisiSaatIni});
}

/// @nodoc
class _$MilestoneResponseCopyWithImpl<$Res, $Val extends MilestoneResponse>
    implements $MilestoneResponseCopyWith<$Res> {
  _$MilestoneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MilestoneResponse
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
abstract class _$$MilestoneResponseImplCopyWith<$Res>
    implements $MilestoneResponseCopyWith<$Res> {
  factory _$$MilestoneResponseImplCopyWith(_$MilestoneResponseImpl value,
          $Res Function(_$MilestoneResponseImpl) then) =
      __$$MilestoneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'label') dynamic label,
      @JsonKey(name: 'status') dynamic status,
      @JsonKey(name: 'posisi_saat_ini') dynamic posisiSaatIni});
}

/// @nodoc
class __$$MilestoneResponseImplCopyWithImpl<$Res>
    extends _$MilestoneResponseCopyWithImpl<$Res, _$MilestoneResponseImpl>
    implements _$$MilestoneResponseImplCopyWith<$Res> {
  __$$MilestoneResponseImplCopyWithImpl(_$MilestoneResponseImpl _value,
      $Res Function(_$MilestoneResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
    Object? status = freezed,
    Object? posisiSaatIni = freezed,
  }) {
    return _then(_$MilestoneResponseImpl(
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
class _$MilestoneResponseImpl implements _MilestoneResponse {
  const _$MilestoneResponseImpl(
      {@JsonKey(name: 'label') this.label,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'posisi_saat_ini') this.posisiSaatIni});

  factory _$MilestoneResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MilestoneResponseImplFromJson(json);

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
    return 'MilestoneResponse(label: $label, status: $status, posisiSaatIni: $posisiSaatIni)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MilestoneResponseImpl &&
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

  /// Create a copy of MilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MilestoneResponseImplCopyWith<_$MilestoneResponseImpl> get copyWith =>
      __$$MilestoneResponseImplCopyWithImpl<_$MilestoneResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MilestoneResponseImplToJson(
      this,
    );
  }
}

abstract class _MilestoneResponse implements MilestoneResponse {
  const factory _MilestoneResponse(
          {@JsonKey(name: 'label') final dynamic label,
          @JsonKey(name: 'status') final dynamic status,
          @JsonKey(name: 'posisi_saat_ini') final dynamic posisiSaatIni}) =
      _$MilestoneResponseImpl;

  factory _MilestoneResponse.fromJson(Map<String, dynamic> json) =
      _$MilestoneResponseImpl.fromJson;

  @override
  @JsonKey(name: 'label')
  dynamic get label;
  @override
  @JsonKey(name: 'status')
  dynamic get status;
  @override
  @JsonKey(name: 'posisi_saat_ini')
  dynamic get posisiSaatIni;

  /// Create a copy of MilestoneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MilestoneResponseImplCopyWith<_$MilestoneResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
