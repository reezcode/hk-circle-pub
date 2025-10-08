// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'park_invoice_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkInvoiceListResponseImpl _$$ParkInvoiceListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ParkInvoiceListResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              ParkInvoiceItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
      totalPage: (json['totalPage'] as num?)?.toInt(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$ParkInvoiceListResponseImplToJson(
        _$ParkInvoiceListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'total': instance.total,
      'totalPage': instance.totalPage,
      'success': instance.success,
    };

_$ParkInvoiceItemResponseImpl _$$ParkInvoiceItemResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ParkInvoiceItemResponseImpl(
      id: json['id'],
      statusInput: json['status_input'],
      jenisKontrak: json['jenis_kontrak'],
      divisiUser: json['divisi_user'],
      divisiKode: json['divisi_kode'],
      namaDivisi: json['nama_divisi'],
      noSpk: json['no_spk'],
      noBap: json['no_bap'],
      namaPerusahaan: json['nama_perusahaan'],
      idPengendalianSubkon: json['id_pengendalian_subkon'],
      idLelang: json['id_lelang'],
      urutan: json['urutan'],
      kelengkapanPartner: json['kelengkapan_partner'],
      statusKelengkapanPartner: json['status_kelengkapan_partner'],
      kelengkapanSam: json['kelengkapan_sam'],
      statusKelengkapanSam: json['status_kelengkapan_sam'],
      kelengkapanKapro: json['kelengkapan_kapro'],
      statusKelengkapanKapro: json['status_kelengkapan_kapro'],
      verifikasiOperasi: json['verifikasi_operasi'],
      statusVerifikasiOperasi: json['status_verifikasi_operasi'],
      labelVerifikasiOperasi: json['label_verifikasi_operasi'],
      usernameVerifikatorOperasi: json['username_verifikator_operasi'],
      namaVerifikatorOperasi: json['nama_verifikator_operasi'],
      verifikasiProcurement: json['verifikasi_procurement'],
      statusVerifikasiProcurement: json['status_verifikasi_procurement'],
      labelVerifikasiProcurement: json['label_verifikasi_procurement'],
      usernameVerifikatorProcurement: json['username_verifikator_procurement'],
      namaVerifikatorProcurement: json['nama_verifikator_procurement'],
      verifikasiKeuangan: json['verifikasi_keuangan'],
      statusVerifikasiKeuangan: json['status_verifikasi_keuangan'],
      labelVerifikasiKeuangan: json['label_verifikasi_keuangan'],
      usernameVerifikatorKeuangan: json['username_verifikator_keuangan'],
      namaVerifikatorKeuangan: json['nama_verifikator_keuangan'],
      verifikasiSvp: json['verifikasi_svp'],
      statusVerifikasiSvp: json['status_verifikasi_svp'],
      labelVerifikasiSvp: json['label_verifikasi_svp'],
      usernameVerifikatorSvp: json['username_verifikator_svp'],
      namaVerifikatorSvp: json['nama_verifikator_svp'],
      verifikasiEvp: json['verifikasi_evp'],
      statusVerifikasiEvp: json['status_verifikasi_evp'],
      labelVerifikasiEvp: json['label_verifikasi_evp'],
      usernameVerifikatorEvp: json['username_verifikator_evp'],
      namaVerifikatorEvp: json['nama_verifikator_evp'],
      namaProyek: json['nama_proyek'],
      nilai: json['nilai'],
      statusParkInvoice: json['status_park_invoice'],
      labelParkInvoice: json['label_park_invoice'],
      milestones: (json['milestones'] as List<dynamic>?)
          ?.map((e) => MilestoneResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      canVerify: json['can_verify'],
    );

Map<String, dynamic> _$$ParkInvoiceItemResponseImplToJson(
        _$ParkInvoiceItemResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status_input': instance.statusInput,
      'jenis_kontrak': instance.jenisKontrak,
      'divisi_user': instance.divisiUser,
      'divisi_kode': instance.divisiKode,
      'nama_divisi': instance.namaDivisi,
      'no_spk': instance.noSpk,
      'no_bap': instance.noBap,
      'nama_perusahaan': instance.namaPerusahaan,
      'id_pengendalian_subkon': instance.idPengendalianSubkon,
      'id_lelang': instance.idLelang,
      'urutan': instance.urutan,
      'kelengkapan_partner': instance.kelengkapanPartner,
      'status_kelengkapan_partner': instance.statusKelengkapanPartner,
      'kelengkapan_sam': instance.kelengkapanSam,
      'status_kelengkapan_sam': instance.statusKelengkapanSam,
      'kelengkapan_kapro': instance.kelengkapanKapro,
      'status_kelengkapan_kapro': instance.statusKelengkapanKapro,
      'verifikasi_operasi': instance.verifikasiOperasi,
      'status_verifikasi_operasi': instance.statusVerifikasiOperasi,
      'label_verifikasi_operasi': instance.labelVerifikasiOperasi,
      'username_verifikator_operasi': instance.usernameVerifikatorOperasi,
      'nama_verifikator_operasi': instance.namaVerifikatorOperasi,
      'verifikasi_procurement': instance.verifikasiProcurement,
      'status_verifikasi_procurement': instance.statusVerifikasiProcurement,
      'label_verifikasi_procurement': instance.labelVerifikasiProcurement,
      'username_verifikator_procurement':
          instance.usernameVerifikatorProcurement,
      'nama_verifikator_procurement': instance.namaVerifikatorProcurement,
      'verifikasi_keuangan': instance.verifikasiKeuangan,
      'status_verifikasi_keuangan': instance.statusVerifikasiKeuangan,
      'label_verifikasi_keuangan': instance.labelVerifikasiKeuangan,
      'username_verifikator_keuangan': instance.usernameVerifikatorKeuangan,
      'nama_verifikator_keuangan': instance.namaVerifikatorKeuangan,
      'verifikasi_svp': instance.verifikasiSvp,
      'status_verifikasi_svp': instance.statusVerifikasiSvp,
      'label_verifikasi_svp': instance.labelVerifikasiSvp,
      'username_verifikator_svp': instance.usernameVerifikatorSvp,
      'nama_verifikator_svp': instance.namaVerifikatorSvp,
      'verifikasi_evp': instance.verifikasiEvp,
      'status_verifikasi_evp': instance.statusVerifikasiEvp,
      'label_verifikasi_evp': instance.labelVerifikasiEvp,
      'username_verifikator_evp': instance.usernameVerifikatorEvp,
      'nama_verifikator_evp': instance.namaVerifikatorEvp,
      'nama_proyek': instance.namaProyek,
      'nilai': instance.nilai,
      'status_park_invoice': instance.statusParkInvoice,
      'label_park_invoice': instance.labelParkInvoice,
      'milestones': instance.milestones,
      'can_verify': instance.canVerify,
    };

_$MilestoneResponseImpl _$$MilestoneResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MilestoneResponseImpl(
      label: json['label'],
      status: json['status'],
      posisiSaatIni: json['posisi_saat_ini'],
    );

Map<String, dynamic> _$$MilestoneResponseImplToJson(
        _$MilestoneResponseImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'status': instance.status,
      'posisi_saat_ini': instance.posisiSaatIni,
    };
