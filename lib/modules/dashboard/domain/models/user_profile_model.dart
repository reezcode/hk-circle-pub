class UserProfileModel {
  final int id;
  final String userName;
  final String nama;
  final String? divisiKode;
  final int tipeUser;
  final String namaJabatan;
  final String email;
  final String? phone;
  final String? mobilePhone;
  final String? alamat;
  final UserAccessInfoModel userAccess;
  final int unverifiedParkInvoice;
  final int unverifiedPostInvoice;

  const UserProfileModel({
    required this.id,
    required this.userName,
    required this.nama,
    this.divisiKode,
    required this.tipeUser,
    required this.namaJabatan,
    required this.email,
    this.phone,
    this.mobilePhone,
    this.alamat,
    required this.userAccess,
    required this.unverifiedParkInvoice,
    required this.unverifiedPostInvoice,
  });

  factory UserProfileModel.fromEntity(dynamic response) {
    final data = response.data;
    final userAccess = response.userAccess;

    return UserProfileModel(
      id: data?.id ?? 0,
      userName: data?.userName ?? '',
      nama: data?.nama ?? '',
      divisiKode: data?.divisiKode,
      tipeUser: data?.tipeUser ?? 0,
      namaJabatan: data?.namaJabatan ?? '',
      email: () {
        if (data?.email == null || data!.email!.isEmpty) {
          return '-';
        } else {
          return data.email ?? '-';
        }
      }(),
      phone: data?.phone?.toString(),
      mobilePhone: data?.mobilePhone?.toString(),
      alamat: data?.alamat?.toString(),
      userAccess: UserAccessInfoModel.fromEntity(userAccess),
      unverifiedParkInvoice: response.unverifiedParkInvoice ?? 0,
      unverifiedPostInvoice: response.unverifiedPostInvoice ?? 0,
    );
  }
}

class UserAccessInfoModel {
  final int id;
  final String namaJabatan;
  final String? spbMAuth;
  final String? poMAuth;
  final String? penerimaanMAuth;
  final String? pengeluaranMAuth;
  final String? tipeJabatan;
  final String? pengendalianSubkon;
  final String? parkInvoice;
  final String? postInvoice;
  final String? dbcr;
  final String? dcr;
  final String? drt;
  final String? drp;
  final String? iCatalog;
  final String? cCatalog;
  final String? pengumumanPemenang;
  final String? infoLelang;
  final String? eauction;
  final String? evaluasi;
  final String? daftarKontrak;
  final String? divisiDo;

  const UserAccessInfoModel({
    required this.id,
    required this.namaJabatan,
    this.spbMAuth,
    this.poMAuth,
    this.penerimaanMAuth,
    this.pengeluaranMAuth,
    this.tipeJabatan,
    this.pengendalianSubkon,
    this.parkInvoice,
    this.postInvoice,
    this.dbcr,
    this.dcr,
    this.drt,
    this.drp,
    this.iCatalog,
    this.cCatalog,
    this.pengumumanPemenang,
    this.infoLelang,
    this.eauction,
    this.evaluasi,
    this.daftarKontrak,
    this.divisiDo,
  });

  factory UserAccessInfoModel.fromEntity(dynamic userAccess) {
    return UserAccessInfoModel(
      id: userAccess?.id ?? 0,
      namaJabatan: userAccess?.namaJabatan ?? '',
      spbMAuth: userAccess?.spbMAuth,
      poMAuth: userAccess?.poMAuth,
      penerimaanMAuth: userAccess?.penerimaanMAuth,
      pengeluaranMAuth: userAccess?.pengeluaranMAuth,
      tipeJabatan: userAccess?.tipeJabatan,
      pengendalianSubkon: userAccess?.pengendalianSubkon,
      parkInvoice: userAccess?.parkInvoice,
      postInvoice: userAccess?.postInvoice,
      dbcr: userAccess?.dbcr,
      dcr: userAccess?.dcr,
      drt: userAccess?.drt,
      drp: userAccess?.drp,
      iCatalog: userAccess?.iCatalog,
      cCatalog: userAccess?.cCatalog,
      pengumumanPemenang: userAccess?.pengumumanPemenang,
      infoLelang: userAccess?.infoLelang,
      eauction: userAccess?.eauction,
      evaluasi: userAccess?.evaluasi,
      daftarKontrak: userAccess?.daftarKontrak,
      divisiDo: userAccess?.divisiDo?.toString(),
    );
  }
}
