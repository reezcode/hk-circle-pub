// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_detail_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceDetailResponse _$InvoiceDetailResponseFromJson(
    Map<String, dynamic> json) {
  return _InvoiceDetailResponse.fromJson(json);
}

/// @nodoc
mixin _$InvoiceDetailResponse {
  @JsonKey(name: "data")
  Data? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "success")
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this InvoiceDetailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceDetailResponseCopyWith<InvoiceDetailResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceDetailResponseCopyWith<$Res> {
  factory $InvoiceDetailResponseCopyWith(InvoiceDetailResponse value,
          $Res Function(InvoiceDetailResponse) then) =
      _$InvoiceDetailResponseCopyWithImpl<$Res, InvoiceDetailResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") Data? data,
      @JsonKey(name: "success") bool? success});

  $DataCopyWith<$Res>? get data;
}

/// @nodoc
class _$InvoiceDetailResponseCopyWithImpl<$Res,
        $Val extends InvoiceDetailResponse>
    implements $InvoiceDetailResponseCopyWith<$Res> {
  _$InvoiceDetailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceDetailResponse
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
              as Data?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of InvoiceDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $DataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoiceDetailResponseImplCopyWith<$Res>
    implements $InvoiceDetailResponseCopyWith<$Res> {
  factory _$$InvoiceDetailResponseImplCopyWith(
          _$InvoiceDetailResponseImpl value,
          $Res Function(_$InvoiceDetailResponseImpl) then) =
      __$$InvoiceDetailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") Data? data,
      @JsonKey(name: "success") bool? success});

  @override
  $DataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$InvoiceDetailResponseImplCopyWithImpl<$Res>
    extends _$InvoiceDetailResponseCopyWithImpl<$Res,
        _$InvoiceDetailResponseImpl>
    implements _$$InvoiceDetailResponseImplCopyWith<$Res> {
  __$$InvoiceDetailResponseImplCopyWithImpl(_$InvoiceDetailResponseImpl _value,
      $Res Function(_$InvoiceDetailResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? success = freezed,
  }) {
    return _then(_$InvoiceDetailResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Data?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceDetailResponseImpl implements _InvoiceDetailResponse {
  const _$InvoiceDetailResponseImpl(
      {@JsonKey(name: "data") this.data,
      @JsonKey(name: "success") this.success});

  factory _$InvoiceDetailResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceDetailResponseImplFromJson(json);

  @override
  @JsonKey(name: "data")
  final Data? data;
  @override
  @JsonKey(name: "success")
  final bool? success;

  @override
  String toString() {
    return 'InvoiceDetailResponse(data: $data, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceDetailResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data, success);

  /// Create a copy of InvoiceDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceDetailResponseImplCopyWith<_$InvoiceDetailResponseImpl>
      get copyWith => __$$InvoiceDetailResponseImplCopyWithImpl<
          _$InvoiceDetailResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceDetailResponseImplToJson(
      this,
    );
  }
}

abstract class _InvoiceDetailResponse implements InvoiceDetailResponse {
  const factory _InvoiceDetailResponse(
          {@JsonKey(name: "data") final Data? data,
          @JsonKey(name: "success") final bool? success}) =
      _$InvoiceDetailResponseImpl;

  factory _InvoiceDetailResponse.fromJson(Map<String, dynamic> json) =
      _$InvoiceDetailResponseImpl.fromJson;

  @override
  @JsonKey(name: "data")
  Data? get data;
  @override
  @JsonKey(name: "success")
  bool? get success;

  /// Create a copy of InvoiceDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceDetailResponseImplCopyWith<_$InvoiceDetailResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Data _$DataFromJson(Map<String, dynamic> json) {
  return _Data.fromJson(json);
}

/// @nodoc
mixin _$Data {
  @JsonKey(name: "id")
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_proyek")
  dynamic get namaProyek => throw _privateConstructorUsedError;
  @JsonKey(name: "no_spk")
  String? get noSpk => throw _privateConstructorUsedError;
  @JsonKey(name: "no_bap")
  String? get noBap => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_perusahaan")
  String? get namaPerusahaan => throw _privateConstructorUsedError;
  @JsonKey(name: "status_input")
  int? get statusInput => throw _privateConstructorUsedError;
  @JsonKey(name: "jenis_kontrak")
  String? get jenisKontrak => throw _privateConstructorUsedError;
  @JsonKey(name: "divisi_user")
  String? get divisiUser => throw _privateConstructorUsedError;
  @JsonKey(name: "nama_divisi")
  String? get namaDivisi => throw _privateConstructorUsedError;
  @JsonKey(name: "id_kontrak_baru")
  int? get idKontrakBaru => throw _privateConstructorUsedError;
  @JsonKey(name: "id_lelang")
  int? get idLelang => throw _privateConstructorUsedError;
  @JsonKey(name: "status_kontrak")
  int? get statusKontrak => throw _privateConstructorUsedError;
  @JsonKey(name: "no_kontrak")
  String? get noKontrak => throw _privateConstructorUsedError;
  @JsonKey(name: "id_pengendalian_subkon")
  int? get idPengendalianSubkon => throw _privateConstructorUsedError;
  @JsonKey(name: "nilai")
  int? get nilai => throw _privateConstructorUsedError;
  @JsonKey(name: "cara_pembayaran")
  dynamic get caraPembayaran => throw _privateConstructorUsedError;
  @JsonKey(name: "id_rek_deb")
  dynamic get idRekDeb => throw _privateConstructorUsedError;
  @JsonKey(name: "rekening_debet")
  dynamic get rekeningDebet => throw _privateConstructorUsedError;
  @JsonKey(name: "nomor_proyek")
  String? get nomorProyek => throw _privateConstructorUsedError;
  @JsonKey(name: "tanggal_input")
  DateTime? get tanggalInput => throw _privateConstructorUsedError;
  @JsonKey(name: "kota")
  dynamic get kota => throw _privateConstructorUsedError;
  @JsonKey(name: "kelengkapan_partner")
  int? get kelengkapanPartner => throw _privateConstructorUsedError;
  @JsonKey(name: "realisasi")
  String? get realisasi => throw _privateConstructorUsedError;
  @JsonKey(name: "verifications")
  List<Verification>? get verifications => throw _privateConstructorUsedError;
  @JsonKey(name: "document_recap")
  DocumentRecap? get documentRecap => throw _privateConstructorUsedError;
  @JsonKey(name: 'milestones')
  List<MilestoneResponse>? get milestones => throw _privateConstructorUsedError;
  @JsonKey(name: "can_verify")
  bool? get canVerify => throw _privateConstructorUsedError;

  /// Serializes this Data to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataCopyWith<Data> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) then) =
      _$DataCopyWithImpl<$Res, Data>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "nama_proyek") dynamic namaProyek,
      @JsonKey(name: "no_spk") String? noSpk,
      @JsonKey(name: "no_bap") String? noBap,
      @JsonKey(name: "nama_perusahaan") String? namaPerusahaan,
      @JsonKey(name: "status_input") int? statusInput,
      @JsonKey(name: "jenis_kontrak") String? jenisKontrak,
      @JsonKey(name: "divisi_user") String? divisiUser,
      @JsonKey(name: "nama_divisi") String? namaDivisi,
      @JsonKey(name: "id_kontrak_baru") int? idKontrakBaru,
      @JsonKey(name: "id_lelang") int? idLelang,
      @JsonKey(name: "status_kontrak") int? statusKontrak,
      @JsonKey(name: "no_kontrak") String? noKontrak,
      @JsonKey(name: "id_pengendalian_subkon") int? idPengendalianSubkon,
      @JsonKey(name: "nilai") int? nilai,
      @JsonKey(name: "cara_pembayaran") dynamic caraPembayaran,
      @JsonKey(name: "id_rek_deb") dynamic idRekDeb,
      @JsonKey(name: "rekening_debet") dynamic rekeningDebet,
      @JsonKey(name: "nomor_proyek") String? nomorProyek,
      @JsonKey(name: "tanggal_input") DateTime? tanggalInput,
      @JsonKey(name: "kota") dynamic kota,
      @JsonKey(name: "kelengkapan_partner") int? kelengkapanPartner,
      @JsonKey(name: "realisasi") String? realisasi,
      @JsonKey(name: "verifications") List<Verification>? verifications,
      @JsonKey(name: "document_recap") DocumentRecap? documentRecap,
      @JsonKey(name: 'milestones') List<MilestoneResponse>? milestones,
      @JsonKey(name: "can_verify") bool? canVerify});

  $DocumentRecapCopyWith<$Res>? get documentRecap;
}

/// @nodoc
class _$DataCopyWithImpl<$Res, $Val extends Data>
    implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? namaProyek = freezed,
    Object? noSpk = freezed,
    Object? noBap = freezed,
    Object? namaPerusahaan = freezed,
    Object? statusInput = freezed,
    Object? jenisKontrak = freezed,
    Object? divisiUser = freezed,
    Object? namaDivisi = freezed,
    Object? idKontrakBaru = freezed,
    Object? idLelang = freezed,
    Object? statusKontrak = freezed,
    Object? noKontrak = freezed,
    Object? idPengendalianSubkon = freezed,
    Object? nilai = freezed,
    Object? caraPembayaran = freezed,
    Object? idRekDeb = freezed,
    Object? rekeningDebet = freezed,
    Object? nomorProyek = freezed,
    Object? tanggalInput = freezed,
    Object? kota = freezed,
    Object? kelengkapanPartner = freezed,
    Object? realisasi = freezed,
    Object? verifications = freezed,
    Object? documentRecap = freezed,
    Object? milestones = freezed,
    Object? canVerify = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as dynamic,
      noSpk: freezed == noSpk
          ? _value.noSpk
          : noSpk // ignore: cast_nullable_to_non_nullable
              as String?,
      noBap: freezed == noBap
          ? _value.noBap
          : noBap // ignore: cast_nullable_to_non_nullable
              as String?,
      namaPerusahaan: freezed == namaPerusahaan
          ? _value.namaPerusahaan
          : namaPerusahaan // ignore: cast_nullable_to_non_nullable
              as String?,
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
      idKontrakBaru: freezed == idKontrakBaru
          ? _value.idKontrakBaru
          : idKontrakBaru // ignore: cast_nullable_to_non_nullable
              as int?,
      idLelang: freezed == idLelang
          ? _value.idLelang
          : idLelang // ignore: cast_nullable_to_non_nullable
              as int?,
      statusKontrak: freezed == statusKontrak
          ? _value.statusKontrak
          : statusKontrak // ignore: cast_nullable_to_non_nullable
              as int?,
      noKontrak: freezed == noKontrak
          ? _value.noKontrak
          : noKontrak // ignore: cast_nullable_to_non_nullable
              as String?,
      idPengendalianSubkon: freezed == idPengendalianSubkon
          ? _value.idPengendalianSubkon
          : idPengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as int?,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as int?,
      caraPembayaran: freezed == caraPembayaran
          ? _value.caraPembayaran
          : caraPembayaran // ignore: cast_nullable_to_non_nullable
              as dynamic,
      idRekDeb: freezed == idRekDeb
          ? _value.idRekDeb
          : idRekDeb // ignore: cast_nullable_to_non_nullable
              as dynamic,
      rekeningDebet: freezed == rekeningDebet
          ? _value.rekeningDebet
          : rekeningDebet // ignore: cast_nullable_to_non_nullable
              as dynamic,
      nomorProyek: freezed == nomorProyek
          ? _value.nomorProyek
          : nomorProyek // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggalInput: freezed == tanggalInput
          ? _value.tanggalInput
          : tanggalInput // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      kota: freezed == kota
          ? _value.kota
          : kota // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanPartner: freezed == kelengkapanPartner
          ? _value.kelengkapanPartner
          : kelengkapanPartner // ignore: cast_nullable_to_non_nullable
              as int?,
      realisasi: freezed == realisasi
          ? _value.realisasi
          : realisasi // ignore: cast_nullable_to_non_nullable
              as String?,
      verifications: freezed == verifications
          ? _value.verifications
          : verifications // ignore: cast_nullable_to_non_nullable
              as List<Verification>?,
      documentRecap: freezed == documentRecap
          ? _value.documentRecap
          : documentRecap // ignore: cast_nullable_to_non_nullable
              as DocumentRecap?,
      milestones: freezed == milestones
          ? _value.milestones
          : milestones // ignore: cast_nullable_to_non_nullable
              as List<MilestoneResponse>?,
      canVerify: freezed == canVerify
          ? _value.canVerify
          : canVerify // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DocumentRecapCopyWith<$Res>? get documentRecap {
    if (_value.documentRecap == null) {
      return null;
    }

    return $DocumentRecapCopyWith<$Res>(_value.documentRecap!, (value) {
      return _then(_value.copyWith(documentRecap: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DataImplCopyWith<$Res> implements $DataCopyWith<$Res> {
  factory _$$DataImplCopyWith(
          _$DataImpl value, $Res Function(_$DataImpl) then) =
      __$$DataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int? id,
      @JsonKey(name: "nama_proyek") dynamic namaProyek,
      @JsonKey(name: "no_spk") String? noSpk,
      @JsonKey(name: "no_bap") String? noBap,
      @JsonKey(name: "nama_perusahaan") String? namaPerusahaan,
      @JsonKey(name: "status_input") int? statusInput,
      @JsonKey(name: "jenis_kontrak") String? jenisKontrak,
      @JsonKey(name: "divisi_user") String? divisiUser,
      @JsonKey(name: "nama_divisi") String? namaDivisi,
      @JsonKey(name: "id_kontrak_baru") int? idKontrakBaru,
      @JsonKey(name: "id_lelang") int? idLelang,
      @JsonKey(name: "status_kontrak") int? statusKontrak,
      @JsonKey(name: "no_kontrak") String? noKontrak,
      @JsonKey(name: "id_pengendalian_subkon") int? idPengendalianSubkon,
      @JsonKey(name: "nilai") int? nilai,
      @JsonKey(name: "cara_pembayaran") dynamic caraPembayaran,
      @JsonKey(name: "id_rek_deb") dynamic idRekDeb,
      @JsonKey(name: "rekening_debet") dynamic rekeningDebet,
      @JsonKey(name: "nomor_proyek") String? nomorProyek,
      @JsonKey(name: "tanggal_input") DateTime? tanggalInput,
      @JsonKey(name: "kota") dynamic kota,
      @JsonKey(name: "kelengkapan_partner") int? kelengkapanPartner,
      @JsonKey(name: "realisasi") String? realisasi,
      @JsonKey(name: "verifications") List<Verification>? verifications,
      @JsonKey(name: "document_recap") DocumentRecap? documentRecap,
      @JsonKey(name: 'milestones') List<MilestoneResponse>? milestones,
      @JsonKey(name: "can_verify") bool? canVerify});

  @override
  $DocumentRecapCopyWith<$Res>? get documentRecap;
}

/// @nodoc
class __$$DataImplCopyWithImpl<$Res>
    extends _$DataCopyWithImpl<$Res, _$DataImpl>
    implements _$$DataImplCopyWith<$Res> {
  __$$DataImplCopyWithImpl(_$DataImpl _value, $Res Function(_$DataImpl) _then)
      : super(_value, _then);

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? namaProyek = freezed,
    Object? noSpk = freezed,
    Object? noBap = freezed,
    Object? namaPerusahaan = freezed,
    Object? statusInput = freezed,
    Object? jenisKontrak = freezed,
    Object? divisiUser = freezed,
    Object? namaDivisi = freezed,
    Object? idKontrakBaru = freezed,
    Object? idLelang = freezed,
    Object? statusKontrak = freezed,
    Object? noKontrak = freezed,
    Object? idPengendalianSubkon = freezed,
    Object? nilai = freezed,
    Object? caraPembayaran = freezed,
    Object? idRekDeb = freezed,
    Object? rekeningDebet = freezed,
    Object? nomorProyek = freezed,
    Object? tanggalInput = freezed,
    Object? kota = freezed,
    Object? kelengkapanPartner = freezed,
    Object? realisasi = freezed,
    Object? verifications = freezed,
    Object? documentRecap = freezed,
    Object? milestones = freezed,
    Object? canVerify = freezed,
  }) {
    return _then(_$DataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      namaProyek: freezed == namaProyek
          ? _value.namaProyek
          : namaProyek // ignore: cast_nullable_to_non_nullable
              as dynamic,
      noSpk: freezed == noSpk
          ? _value.noSpk
          : noSpk // ignore: cast_nullable_to_non_nullable
              as String?,
      noBap: freezed == noBap
          ? _value.noBap
          : noBap // ignore: cast_nullable_to_non_nullable
              as String?,
      namaPerusahaan: freezed == namaPerusahaan
          ? _value.namaPerusahaan
          : namaPerusahaan // ignore: cast_nullable_to_non_nullable
              as String?,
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
      idKontrakBaru: freezed == idKontrakBaru
          ? _value.idKontrakBaru
          : idKontrakBaru // ignore: cast_nullable_to_non_nullable
              as int?,
      idLelang: freezed == idLelang
          ? _value.idLelang
          : idLelang // ignore: cast_nullable_to_non_nullable
              as int?,
      statusKontrak: freezed == statusKontrak
          ? _value.statusKontrak
          : statusKontrak // ignore: cast_nullable_to_non_nullable
              as int?,
      noKontrak: freezed == noKontrak
          ? _value.noKontrak
          : noKontrak // ignore: cast_nullable_to_non_nullable
              as String?,
      idPengendalianSubkon: freezed == idPengendalianSubkon
          ? _value.idPengendalianSubkon
          : idPengendalianSubkon // ignore: cast_nullable_to_non_nullable
              as int?,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as int?,
      caraPembayaran: freezed == caraPembayaran
          ? _value.caraPembayaran
          : caraPembayaran // ignore: cast_nullable_to_non_nullable
              as dynamic,
      idRekDeb: freezed == idRekDeb
          ? _value.idRekDeb
          : idRekDeb // ignore: cast_nullable_to_non_nullable
              as dynamic,
      rekeningDebet: freezed == rekeningDebet
          ? _value.rekeningDebet
          : rekeningDebet // ignore: cast_nullable_to_non_nullable
              as dynamic,
      nomorProyek: freezed == nomorProyek
          ? _value.nomorProyek
          : nomorProyek // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggalInput: freezed == tanggalInput
          ? _value.tanggalInput
          : tanggalInput // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      kota: freezed == kota
          ? _value.kota
          : kota // ignore: cast_nullable_to_non_nullable
              as dynamic,
      kelengkapanPartner: freezed == kelengkapanPartner
          ? _value.kelengkapanPartner
          : kelengkapanPartner // ignore: cast_nullable_to_non_nullable
              as int?,
      realisasi: freezed == realisasi
          ? _value.realisasi
          : realisasi // ignore: cast_nullable_to_non_nullable
              as String?,
      verifications: freezed == verifications
          ? _value._verifications
          : verifications // ignore: cast_nullable_to_non_nullable
              as List<Verification>?,
      documentRecap: freezed == documentRecap
          ? _value.documentRecap
          : documentRecap // ignore: cast_nullable_to_non_nullable
              as DocumentRecap?,
      milestones: freezed == milestones
          ? _value._milestones
          : milestones // ignore: cast_nullable_to_non_nullable
              as List<MilestoneResponse>?,
      canVerify: freezed == canVerify
          ? _value.canVerify
          : canVerify // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataImpl implements _Data {
  const _$DataImpl(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "nama_proyek") this.namaProyek,
      @JsonKey(name: "no_spk") this.noSpk,
      @JsonKey(name: "no_bap") this.noBap,
      @JsonKey(name: "nama_perusahaan") this.namaPerusahaan,
      @JsonKey(name: "status_input") this.statusInput,
      @JsonKey(name: "jenis_kontrak") this.jenisKontrak,
      @JsonKey(name: "divisi_user") this.divisiUser,
      @JsonKey(name: "nama_divisi") this.namaDivisi,
      @JsonKey(name: "id_kontrak_baru") this.idKontrakBaru,
      @JsonKey(name: "id_lelang") this.idLelang,
      @JsonKey(name: "status_kontrak") this.statusKontrak,
      @JsonKey(name: "no_kontrak") this.noKontrak,
      @JsonKey(name: "id_pengendalian_subkon") this.idPengendalianSubkon,
      @JsonKey(name: "nilai") this.nilai,
      @JsonKey(name: "cara_pembayaran") this.caraPembayaran,
      @JsonKey(name: "id_rek_deb") this.idRekDeb,
      @JsonKey(name: "rekening_debet") this.rekeningDebet,
      @JsonKey(name: "nomor_proyek") this.nomorProyek,
      @JsonKey(name: "tanggal_input") this.tanggalInput,
      @JsonKey(name: "kota") this.kota,
      @JsonKey(name: "kelengkapan_partner") this.kelengkapanPartner,
      @JsonKey(name: "realisasi") this.realisasi,
      @JsonKey(name: "verifications") final List<Verification>? verifications,
      @JsonKey(name: "document_recap") this.documentRecap,
      @JsonKey(name: 'milestones') final List<MilestoneResponse>? milestones,
      @JsonKey(name: "can_verify") this.canVerify})
      : _verifications = verifications,
        _milestones = milestones;

  factory _$DataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int? id;
  @override
  @JsonKey(name: "nama_proyek")
  final dynamic namaProyek;
  @override
  @JsonKey(name: "no_spk")
  final String? noSpk;
  @override
  @JsonKey(name: "no_bap")
  final String? noBap;
  @override
  @JsonKey(name: "nama_perusahaan")
  final String? namaPerusahaan;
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
  @JsonKey(name: "id_kontrak_baru")
  final int? idKontrakBaru;
  @override
  @JsonKey(name: "id_lelang")
  final int? idLelang;
  @override
  @JsonKey(name: "status_kontrak")
  final int? statusKontrak;
  @override
  @JsonKey(name: "no_kontrak")
  final String? noKontrak;
  @override
  @JsonKey(name: "id_pengendalian_subkon")
  final int? idPengendalianSubkon;
  @override
  @JsonKey(name: "nilai")
  final int? nilai;
  @override
  @JsonKey(name: "cara_pembayaran")
  final dynamic caraPembayaran;
  @override
  @JsonKey(name: "id_rek_deb")
  final dynamic idRekDeb;
  @override
  @JsonKey(name: "rekening_debet")
  final dynamic rekeningDebet;
  @override
  @JsonKey(name: "nomor_proyek")
  final String? nomorProyek;
  @override
  @JsonKey(name: "tanggal_input")
  final DateTime? tanggalInput;
  @override
  @JsonKey(name: "kota")
  final dynamic kota;
  @override
  @JsonKey(name: "kelengkapan_partner")
  final int? kelengkapanPartner;
  @override
  @JsonKey(name: "realisasi")
  final String? realisasi;
  final List<Verification>? _verifications;
  @override
  @JsonKey(name: "verifications")
  List<Verification>? get verifications {
    final value = _verifications;
    if (value == null) return null;
    if (_verifications is EqualUnmodifiableListView) return _verifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "document_recap")
  final DocumentRecap? documentRecap;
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
  @JsonKey(name: "can_verify")
  final bool? canVerify;

  @override
  String toString() {
    return 'Data(id: $id, namaProyek: $namaProyek, noSpk: $noSpk, noBap: $noBap, namaPerusahaan: $namaPerusahaan, statusInput: $statusInput, jenisKontrak: $jenisKontrak, divisiUser: $divisiUser, namaDivisi: $namaDivisi, idKontrakBaru: $idKontrakBaru, idLelang: $idLelang, statusKontrak: $statusKontrak, noKontrak: $noKontrak, idPengendalianSubkon: $idPengendalianSubkon, nilai: $nilai, caraPembayaran: $caraPembayaran, idRekDeb: $idRekDeb, rekeningDebet: $rekeningDebet, nomorProyek: $nomorProyek, tanggalInput: $tanggalInput, kota: $kota, kelengkapanPartner: $kelengkapanPartner, realisasi: $realisasi, verifications: $verifications, documentRecap: $documentRecap, milestones: $milestones, canVerify: $canVerify)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality()
                .equals(other.namaProyek, namaProyek) &&
            (identical(other.noSpk, noSpk) || other.noSpk == noSpk) &&
            (identical(other.noBap, noBap) || other.noBap == noBap) &&
            (identical(other.namaPerusahaan, namaPerusahaan) ||
                other.namaPerusahaan == namaPerusahaan) &&
            (identical(other.statusInput, statusInput) ||
                other.statusInput == statusInput) &&
            (identical(other.jenisKontrak, jenisKontrak) ||
                other.jenisKontrak == jenisKontrak) &&
            (identical(other.divisiUser, divisiUser) ||
                other.divisiUser == divisiUser) &&
            (identical(other.namaDivisi, namaDivisi) ||
                other.namaDivisi == namaDivisi) &&
            (identical(other.idKontrakBaru, idKontrakBaru) ||
                other.idKontrakBaru == idKontrakBaru) &&
            (identical(other.idLelang, idLelang) ||
                other.idLelang == idLelang) &&
            (identical(other.statusKontrak, statusKontrak) ||
                other.statusKontrak == statusKontrak) &&
            (identical(other.noKontrak, noKontrak) ||
                other.noKontrak == noKontrak) &&
            (identical(other.idPengendalianSubkon, idPengendalianSubkon) ||
                other.idPengendalianSubkon == idPengendalianSubkon) &&
            (identical(other.nilai, nilai) || other.nilai == nilai) &&
            const DeepCollectionEquality()
                .equals(other.caraPembayaran, caraPembayaran) &&
            const DeepCollectionEquality().equals(other.idRekDeb, idRekDeb) &&
            const DeepCollectionEquality()
                .equals(other.rekeningDebet, rekeningDebet) &&
            (identical(other.nomorProyek, nomorProyek) ||
                other.nomorProyek == nomorProyek) &&
            (identical(other.tanggalInput, tanggalInput) ||
                other.tanggalInput == tanggalInput) &&
            const DeepCollectionEquality().equals(other.kota, kota) &&
            (identical(other.kelengkapanPartner, kelengkapanPartner) ||
                other.kelengkapanPartner == kelengkapanPartner) &&
            (identical(other.realisasi, realisasi) ||
                other.realisasi == realisasi) &&
            const DeepCollectionEquality()
                .equals(other._verifications, _verifications) &&
            (identical(other.documentRecap, documentRecap) ||
                other.documentRecap == documentRecap) &&
            const DeepCollectionEquality()
                .equals(other._milestones, _milestones) &&
            (identical(other.canVerify, canVerify) ||
                other.canVerify == canVerify));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        const DeepCollectionEquality().hash(namaProyek),
        noSpk,
        noBap,
        namaPerusahaan,
        statusInput,
        jenisKontrak,
        divisiUser,
        namaDivisi,
        idKontrakBaru,
        idLelang,
        statusKontrak,
        noKontrak,
        idPengendalianSubkon,
        nilai,
        const DeepCollectionEquality().hash(caraPembayaran),
        const DeepCollectionEquality().hash(idRekDeb),
        const DeepCollectionEquality().hash(rekeningDebet),
        nomorProyek,
        tanggalInput,
        const DeepCollectionEquality().hash(kota),
        kelengkapanPartner,
        realisasi,
        const DeepCollectionEquality().hash(_verifications),
        documentRecap,
        const DeepCollectionEquality().hash(_milestones),
        canVerify
      ]);

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      __$$DataImplCopyWithImpl<_$DataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataImplToJson(
      this,
    );
  }
}

abstract class _Data implements Data {
  const factory _Data(
      {@JsonKey(name: "id") final int? id,
      @JsonKey(name: "nama_proyek") final dynamic namaProyek,
      @JsonKey(name: "no_spk") final String? noSpk,
      @JsonKey(name: "no_bap") final String? noBap,
      @JsonKey(name: "nama_perusahaan") final String? namaPerusahaan,
      @JsonKey(name: "status_input") final int? statusInput,
      @JsonKey(name: "jenis_kontrak") final String? jenisKontrak,
      @JsonKey(name: "divisi_user") final String? divisiUser,
      @JsonKey(name: "nama_divisi") final String? namaDivisi,
      @JsonKey(name: "id_kontrak_baru") final int? idKontrakBaru,
      @JsonKey(name: "id_lelang") final int? idLelang,
      @JsonKey(name: "status_kontrak") final int? statusKontrak,
      @JsonKey(name: "no_kontrak") final String? noKontrak,
      @JsonKey(name: "id_pengendalian_subkon") final int? idPengendalianSubkon,
      @JsonKey(name: "nilai") final int? nilai,
      @JsonKey(name: "cara_pembayaran") final dynamic caraPembayaran,
      @JsonKey(name: "id_rek_deb") final dynamic idRekDeb,
      @JsonKey(name: "rekening_debet") final dynamic rekeningDebet,
      @JsonKey(name: "nomor_proyek") final String? nomorProyek,
      @JsonKey(name: "tanggal_input") final DateTime? tanggalInput,
      @JsonKey(name: "kota") final dynamic kota,
      @JsonKey(name: "kelengkapan_partner") final int? kelengkapanPartner,
      @JsonKey(name: "realisasi") final String? realisasi,
      @JsonKey(name: "verifications") final List<Verification>? verifications,
      @JsonKey(name: "document_recap") final DocumentRecap? documentRecap,
      @JsonKey(name: 'milestones') final List<MilestoneResponse>? milestones,
      @JsonKey(name: "can_verify") final bool? canVerify}) = _$DataImpl;

  factory _Data.fromJson(Map<String, dynamic> json) = _$DataImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int? get id;
  @override
  @JsonKey(name: "nama_proyek")
  dynamic get namaProyek;
  @override
  @JsonKey(name: "no_spk")
  String? get noSpk;
  @override
  @JsonKey(name: "no_bap")
  String? get noBap;
  @override
  @JsonKey(name: "nama_perusahaan")
  String? get namaPerusahaan;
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
  @JsonKey(name: "id_kontrak_baru")
  int? get idKontrakBaru;
  @override
  @JsonKey(name: "id_lelang")
  int? get idLelang;
  @override
  @JsonKey(name: "status_kontrak")
  int? get statusKontrak;
  @override
  @JsonKey(name: "no_kontrak")
  String? get noKontrak;
  @override
  @JsonKey(name: "id_pengendalian_subkon")
  int? get idPengendalianSubkon;
  @override
  @JsonKey(name: "nilai")
  int? get nilai;
  @override
  @JsonKey(name: "cara_pembayaran")
  dynamic get caraPembayaran;
  @override
  @JsonKey(name: "id_rek_deb")
  dynamic get idRekDeb;
  @override
  @JsonKey(name: "rekening_debet")
  dynamic get rekeningDebet;
  @override
  @JsonKey(name: "nomor_proyek")
  String? get nomorProyek;
  @override
  @JsonKey(name: "tanggal_input")
  DateTime? get tanggalInput;
  @override
  @JsonKey(name: "kota")
  dynamic get kota;
  @override
  @JsonKey(name: "kelengkapan_partner")
  int? get kelengkapanPartner;
  @override
  @JsonKey(name: "realisasi")
  String? get realisasi;
  @override
  @JsonKey(name: "verifications")
  List<Verification>? get verifications;
  @override
  @JsonKey(name: "document_recap")
  DocumentRecap? get documentRecap;
  @override
  @JsonKey(name: 'milestones')
  List<MilestoneResponse>? get milestones;
  @override
  @JsonKey(name: "can_verify")
  bool? get canVerify;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DocumentRecap _$DocumentRecapFromJson(Map<String, dynamic> json) {
  return _DocumentRecap.fromJson(json);
}

/// @nodoc
mixin _$DocumentRecap {
  @JsonKey(name: "unmarked")
  int? get unmarked => throw _privateConstructorUsedError;
  @JsonKey(name: "valid")
  int? get valid => throw _privateConstructorUsedError;
  @JsonKey(name: "not_valid")
  int? get notValid => throw _privateConstructorUsedError;

  /// Serializes this DocumentRecap to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentRecap
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentRecapCopyWith<DocumentRecap> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentRecapCopyWith<$Res> {
  factory $DocumentRecapCopyWith(
          DocumentRecap value, $Res Function(DocumentRecap) then) =
      _$DocumentRecapCopyWithImpl<$Res, DocumentRecap>;
  @useResult
  $Res call(
      {@JsonKey(name: "unmarked") int? unmarked,
      @JsonKey(name: "valid") int? valid,
      @JsonKey(name: "not_valid") int? notValid});
}

/// @nodoc
class _$DocumentRecapCopyWithImpl<$Res, $Val extends DocumentRecap>
    implements $DocumentRecapCopyWith<$Res> {
  _$DocumentRecapCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentRecap
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unmarked = freezed,
    Object? valid = freezed,
    Object? notValid = freezed,
  }) {
    return _then(_value.copyWith(
      unmarked: freezed == unmarked
          ? _value.unmarked
          : unmarked // ignore: cast_nullable_to_non_nullable
              as int?,
      valid: freezed == valid
          ? _value.valid
          : valid // ignore: cast_nullable_to_non_nullable
              as int?,
      notValid: freezed == notValid
          ? _value.notValid
          : notValid // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DocumentRecapImplCopyWith<$Res>
    implements $DocumentRecapCopyWith<$Res> {
  factory _$$DocumentRecapImplCopyWith(
          _$DocumentRecapImpl value, $Res Function(_$DocumentRecapImpl) then) =
      __$$DocumentRecapImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "unmarked") int? unmarked,
      @JsonKey(name: "valid") int? valid,
      @JsonKey(name: "not_valid") int? notValid});
}

/// @nodoc
class __$$DocumentRecapImplCopyWithImpl<$Res>
    extends _$DocumentRecapCopyWithImpl<$Res, _$DocumentRecapImpl>
    implements _$$DocumentRecapImplCopyWith<$Res> {
  __$$DocumentRecapImplCopyWithImpl(
      _$DocumentRecapImpl _value, $Res Function(_$DocumentRecapImpl) _then)
      : super(_value, _then);

  /// Create a copy of DocumentRecap
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unmarked = freezed,
    Object? valid = freezed,
    Object? notValid = freezed,
  }) {
    return _then(_$DocumentRecapImpl(
      unmarked: freezed == unmarked
          ? _value.unmarked
          : unmarked // ignore: cast_nullable_to_non_nullable
              as int?,
      valid: freezed == valid
          ? _value.valid
          : valid // ignore: cast_nullable_to_non_nullable
              as int?,
      notValid: freezed == notValid
          ? _value.notValid
          : notValid // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentRecapImpl implements _DocumentRecap {
  const _$DocumentRecapImpl(
      {@JsonKey(name: "unmarked") this.unmarked,
      @JsonKey(name: "valid") this.valid,
      @JsonKey(name: "not_valid") this.notValid});

  factory _$DocumentRecapImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentRecapImplFromJson(json);

  @override
  @JsonKey(name: "unmarked")
  final int? unmarked;
  @override
  @JsonKey(name: "valid")
  final int? valid;
  @override
  @JsonKey(name: "not_valid")
  final int? notValid;

  @override
  String toString() {
    return 'DocumentRecap(unmarked: $unmarked, valid: $valid, notValid: $notValid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentRecapImpl &&
            (identical(other.unmarked, unmarked) ||
                other.unmarked == unmarked) &&
            (identical(other.valid, valid) || other.valid == valid) &&
            (identical(other.notValid, notValid) ||
                other.notValid == notValid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, unmarked, valid, notValid);

  /// Create a copy of DocumentRecap
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentRecapImplCopyWith<_$DocumentRecapImpl> get copyWith =>
      __$$DocumentRecapImplCopyWithImpl<_$DocumentRecapImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentRecapImplToJson(
      this,
    );
  }
}

abstract class _DocumentRecap implements DocumentRecap {
  const factory _DocumentRecap(
      {@JsonKey(name: "unmarked") final int? unmarked,
      @JsonKey(name: "valid") final int? valid,
      @JsonKey(name: "not_valid") final int? notValid}) = _$DocumentRecapImpl;

  factory _DocumentRecap.fromJson(Map<String, dynamic> json) =
      _$DocumentRecapImpl.fromJson;

  @override
  @JsonKey(name: "unmarked")
  int? get unmarked;
  @override
  @JsonKey(name: "valid")
  int? get valid;
  @override
  @JsonKey(name: "not_valid")
  int? get notValid;

  /// Create a copy of DocumentRecap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentRecapImplCopyWith<_$DocumentRecapImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Verification _$VerificationFromJson(Map<String, dynamic> json) {
  return _Verification.fromJson(json);
}

/// @nodoc
mixin _$Verification {
  @JsonKey(name: "step")
  String? get step => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  dynamic get status => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  dynamic get label => throw _privateConstructorUsedError;
  @JsonKey(name: "verifikator")
  dynamic get verifikator => throw _privateConstructorUsedError;

  /// Serializes this Verification to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Verification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VerificationCopyWith<Verification> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerificationCopyWith<$Res> {
  factory $VerificationCopyWith(
          Verification value, $Res Function(Verification) then) =
      _$VerificationCopyWithImpl<$Res, Verification>;
  @useResult
  $Res call(
      {@JsonKey(name: "step") String? step,
      @JsonKey(name: "status") dynamic status,
      @JsonKey(name: "label") dynamic label,
      @JsonKey(name: "verifikator") dynamic verifikator});
}

/// @nodoc
class _$VerificationCopyWithImpl<$Res, $Val extends Verification>
    implements $VerificationCopyWith<$Res> {
  _$VerificationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Verification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step = freezed,
    Object? status = freezed,
    Object? label = freezed,
    Object? verifikator = freezed,
  }) {
    return _then(_value.copyWith(
      step: freezed == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as dynamic,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikator: freezed == verifikator
          ? _value.verifikator
          : verifikator // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerificationImplCopyWith<$Res>
    implements $VerificationCopyWith<$Res> {
  factory _$$VerificationImplCopyWith(
          _$VerificationImpl value, $Res Function(_$VerificationImpl) then) =
      __$$VerificationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "step") String? step,
      @JsonKey(name: "status") dynamic status,
      @JsonKey(name: "label") dynamic label,
      @JsonKey(name: "verifikator") dynamic verifikator});
}

/// @nodoc
class __$$VerificationImplCopyWithImpl<$Res>
    extends _$VerificationCopyWithImpl<$Res, _$VerificationImpl>
    implements _$$VerificationImplCopyWith<$Res> {
  __$$VerificationImplCopyWithImpl(
      _$VerificationImpl _value, $Res Function(_$VerificationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Verification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step = freezed,
    Object? status = freezed,
    Object? label = freezed,
    Object? verifikator = freezed,
  }) {
    return _then(_$VerificationImpl(
      step: freezed == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as dynamic,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as dynamic,
      verifikator: freezed == verifikator
          ? _value.verifikator
          : verifikator // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerificationImpl implements _Verification {
  const _$VerificationImpl(
      {@JsonKey(name: "step") this.step,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "label") this.label,
      @JsonKey(name: "verifikator") this.verifikator});

  factory _$VerificationImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerificationImplFromJson(json);

  @override
  @JsonKey(name: "step")
  final String? step;
  @override
  @JsonKey(name: "status")
  final dynamic status;
  @override
  @JsonKey(name: "label")
  final dynamic label;
  @override
  @JsonKey(name: "verifikator")
  final dynamic verifikator;

  @override
  String toString() {
    return 'Verification(step: $step, status: $status, label: $label, verifikator: $verifikator)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerificationImpl &&
            (identical(other.step, step) || other.step == step) &&
            const DeepCollectionEquality().equals(other.status, status) &&
            const DeepCollectionEquality().equals(other.label, label) &&
            const DeepCollectionEquality()
                .equals(other.verifikator, verifikator));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      step,
      const DeepCollectionEquality().hash(status),
      const DeepCollectionEquality().hash(label),
      const DeepCollectionEquality().hash(verifikator));

  /// Create a copy of Verification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerificationImplCopyWith<_$VerificationImpl> get copyWith =>
      __$$VerificationImplCopyWithImpl<_$VerificationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerificationImplToJson(
      this,
    );
  }
}

abstract class _Verification implements Verification {
  const factory _Verification(
          {@JsonKey(name: "step") final String? step,
          @JsonKey(name: "status") final dynamic status,
          @JsonKey(name: "label") final dynamic label,
          @JsonKey(name: "verifikator") final dynamic verifikator}) =
      _$VerificationImpl;

  factory _Verification.fromJson(Map<String, dynamic> json) =
      _$VerificationImpl.fromJson;

  @override
  @JsonKey(name: "step")
  String? get step;
  @override
  @JsonKey(name: "status")
  dynamic get status;
  @override
  @JsonKey(name: "label")
  dynamic get label;
  @override
  @JsonKey(name: "verifikator")
  dynamic get verifikator;

  /// Create a copy of Verification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerificationImplCopyWith<_$VerificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
