import 'package:hk_circle/modules/dashboard/domain/models/user_profile_model.dart';

class UserProfileUiModel {
  final String userName;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String mobilePhoneNumber;
  final String address;
  final String profileImageUrl;
  final String position;
  final String divisionCode;
  final String divisionName;
  final String userType;
  final String jobType;
  final String unverifiedParkInvoice;
  final String unverifiedPostInvoice;
  final UserAccessInfoUiModel userAccess;

  UserProfileUiModel({
    required this.userName,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.mobilePhoneNumber,
    required this.address,
    required this.profileImageUrl,
    required this.position,
    required this.divisionCode,
    required this.divisionName,
    required this.userType,
    required this.jobType,
    required this.unverifiedParkInvoice,
    required this.unverifiedPostInvoice,
    required this.userAccess,
  });

  factory UserProfileUiModel.fromModel(
    UserProfileModel model, {
    String? divisionName,
  }) {
    return UserProfileUiModel(
      userName: model.userName,
      fullName: model.nama,
      email: model.email,
      phoneNumber: model.phone ?? '-',
      mobilePhoneNumber: model.mobilePhone ?? '-',
      address: model.alamat ?? '-',
      profileImageUrl:
          'https://ui-avatars.com/api/?name=${Uri.encodeComponent(model.nama)}&background=random&size=128',
      position: model.namaJabatan,
      divisionCode: model.divisiKode ?? '-',
      divisionName: divisionName ?? model.divisiKode ?? '-',
      userType: _getUserTypeDisplay(model.tipeUser),
      jobType: model.userAccess.tipeJabatan ?? '-',
      unverifiedParkInvoice: model.unverifiedParkInvoice.toString(),
      unverifiedPostInvoice: model.unverifiedPostInvoice.toString(),
      userAccess: UserAccessInfoUiModel.fromModel(model.userAccess),
    );
  }

  factory UserProfileUiModel.skeleton() {
    return UserProfileUiModel(
      userName: 'Loading...',
      fullName: 'Loading...',
      email: 'Loading...',
      phoneNumber: 'Loading...',
      mobilePhoneNumber: 'Loading...',
      address: 'Loading...',
      profileImageUrl: '',
      position: 'Loading...',
      divisionCode: 'Loading...',
      divisionName: 'Loading...',
      userType: 'Loading...',
      jobType: 'Loading...',
      unverifiedParkInvoice: '0',
      unverifiedPostInvoice: '0',
      userAccess: UserAccessInfoUiModel.skeleton(),
    );
  }

  static String _getUserTypeDisplay(int type) {
    switch (type) {
      case 1:
        return 'Admin';
      case 2:
        return 'Manager';
      case 3:
        return 'Staff';
      default:
        return 'Unknown';
    }
  }
}

class UserAccessInfoUiModel {
  final String jobPosition;
  final String jobType;
  final Map<String, String> permissions;
  final Map<String, String> moduleAccess;

  UserAccessInfoUiModel({
    required this.jobPosition,
    required this.jobType,
    required this.permissions,
    required this.moduleAccess,
  });

  factory UserAccessInfoUiModel.fromModel(UserAccessInfoModel model) {
    return UserAccessInfoUiModel(
      jobPosition: model.namaJabatan,
      jobType: model.tipeJabatan ?? '-',
      permissions: {
        'SPB Authority': model.spbMAuth ?? 'No Access',
        'PO Authority': model.poMAuth ?? 'No Access',
        'Receipt Authority': model.penerimaanMAuth ?? 'No Access',
        'Expenditure Authority': model.pengeluaranMAuth ?? 'No Access',
        'Subcontractor Control': model.pengendalianSubkon ?? 'No Access',
      },
      moduleAccess: {
        'Park Invoice': model.parkInvoice ?? 'No Access',
        'Post Invoice': model.postInvoice ?? 'No Access',
        'DBCR': model.dbcr ?? 'No Access',
        'DCR': model.dcr ?? 'No Access',
        'DRT': model.drt ?? 'No Access',
        'DRP': model.drp ?? 'No Access',
        'I-Catalog': model.iCatalog ?? 'No Access',
        'C-Catalog': model.cCatalog ?? 'No Access',
        'Winner Announcement': model.pengumumanPemenang ?? 'No Access',
        'Auction Info': model.infoLelang ?? 'No Access',
        'E-Auction': model.eauction ?? 'No Access',
        'Evaluation': model.evaluasi ?? 'No Access',
        'Contract List': model.daftarKontrak ?? 'No Access',
      },
    );
  }

  factory UserAccessInfoUiModel.skeleton() {
    return UserAccessInfoUiModel(
      jobPosition: 'Loading...',
      jobType: 'Loading...',
      permissions: {},
      moduleAccess: {},
    );
  }
}
