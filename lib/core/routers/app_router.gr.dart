// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [ApprovalPage]
class ApprovalRoute extends PageRouteInfo<ApprovalRouteArgs> {
  ApprovalRoute({
    Key? key,
    required String projectId,
    required String bapNumber,
    required ApprovalAction action,
    required int belumDitandai,
    required int valid,
    required int tidakValid,
    required String docType,
    required String invType,
    required String projectName,
    required String companyName,
    required String date,
    List<PageRouteInfo>? children,
  }) : super(
          ApprovalRoute.name,
          args: ApprovalRouteArgs(
            key: key,
            projectId: projectId,
            bapNumber: bapNumber,
            action: action,
            belumDitandai: belumDitandai,
            valid: valid,
            tidakValid: tidakValid,
            docType: docType,
            invType: invType,
            projectName: projectName,
            companyName: companyName,
            date: date,
          ),
          initialChildren: children,
        );

  static const String name = 'ApprovalRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ApprovalRouteArgs>();
      return ApprovalPage(
        key: args.key,
        projectId: args.projectId,
        bapNumber: args.bapNumber,
        action: args.action,
        belumDitandai: args.belumDitandai,
        valid: args.valid,
        tidakValid: args.tidakValid,
        docType: args.docType,
        invType: args.invType,
        projectName: args.projectName,
        companyName: args.companyName,
        date: args.date,
      );
    },
  );
}

class ApprovalRouteArgs {
  const ApprovalRouteArgs({
    this.key,
    required this.projectId,
    required this.bapNumber,
    required this.action,
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    required this.docType,
    required this.invType,
    required this.projectName,
    required this.companyName,
    required this.date,
  });

  final Key? key;

  final String projectId;

  final String bapNumber;

  final ApprovalAction action;

  final int belumDitandai;

  final int valid;

  final int tidakValid;

  final String docType;

  final String invType;

  final String projectName;

  final String companyName;

  final String date;

  @override
  String toString() {
    return 'ApprovalRouteArgs{key: $key, projectId: $projectId, bapNumber: $bapNumber, action: $action, belumDitandai: $belumDitandai, valid: $valid, tidakValid: $tidakValid, docType: $docType, invType: $invType, projectName: $projectName, companyName: $companyName, date: $date}';
  }
}

/// generated route for
/// [DashboardPage]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
      : super(
          DashboardRoute.name,
          initialChildren: children,
        );

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardPage();
    },
  );
}

/// generated route for
/// [DocumentPreviewPage]
class DocumentPreviewRoute extends PageRouteInfo<DocumentPreviewRouteArgs> {
  DocumentPreviewRoute({
    Key? key,
    required String documentId,
    required String documentTitle,
    required String url,
    required String status,
    required String verifiedBy,
    required String verifiedAt,
    int? invoiceId,
    required String type,
    List<PageRouteInfo>? children,
  }) : super(
          DocumentPreviewRoute.name,
          args: DocumentPreviewRouteArgs(
            key: key,
            documentId: documentId,
            documentTitle: documentTitle,
            url: url,
            status: status,
            verifiedBy: verifiedBy,
            verifiedAt: verifiedAt,
            invoiceId: invoiceId,
            type: type,
          ),
          initialChildren: children,
        );

  static const String name = 'DocumentPreviewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DocumentPreviewRouteArgs>();
      return DocumentPreviewPage(
        key: args.key,
        documentId: args.documentId,
        documentTitle: args.documentTitle,
        url: args.url,
        status: args.status,
        verifiedBy: args.verifiedBy,
        verifiedAt: args.verifiedAt,
        invoiceId: args.invoiceId,
        type: args.type,
      );
    },
  );
}

class DocumentPreviewRouteArgs {
  const DocumentPreviewRouteArgs({
    this.key,
    required this.documentId,
    required this.documentTitle,
    required this.url,
    required this.status,
    required this.verifiedBy,
    required this.verifiedAt,
    this.invoiceId,
    required this.type,
  });

  final Key? key;

  final String documentId;

  final String documentTitle;

  final String url;

  final String status;

  final String verifiedBy;

  final String verifiedAt;

  final int? invoiceId;

  final String type;

  @override
  String toString() {
    return 'DocumentPreviewRouteArgs{key: $key, documentId: $documentId, documentTitle: $documentTitle, url: $url, status: $status, verifiedBy: $verifiedBy, verifiedAt: $verifiedAt, invoiceId: $invoiceId, type: $type}';
  }
}

/// generated route for
/// [InvoiceDetailPage]
class InvoiceDetailRoute extends PageRouteInfo<InvoiceDetailRouteArgs> {
  InvoiceDetailRoute({
    Key? key,
    required String projectId,
    required String invType,
    required String docType,
    List<PageRouteInfo>? children,
  }) : super(
          InvoiceDetailRoute.name,
          args: InvoiceDetailRouteArgs(
            key: key,
            projectId: projectId,
            invType: invType,
            docType: docType,
          ),
          initialChildren: children,
        );

  static const String name = 'InvoiceDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InvoiceDetailRouteArgs>();
      return InvoiceDetailPage(
        key: args.key,
        projectId: args.projectId,
        invType: args.invType,
        docType: args.docType,
      );
    },
  );
}

class InvoiceDetailRouteArgs {
  const InvoiceDetailRouteArgs({
    this.key,
    required this.projectId,
    required this.invType,
    required this.docType,
  });

  final Key? key;

  final String projectId;

  final String invType;

  final String docType;

  @override
  String toString() {
    return 'InvoiceDetailRouteArgs{key: $key, projectId: $projectId, invType: $invType, docType: $docType}';
  }
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginPage();
    },
  );
}

/// generated route for
/// [OtpVerificationPage]
class OtpVerificationRoute extends PageRouteInfo<OtpVerificationRouteArgs> {
  OtpVerificationRoute({
    Key? key,
    required String projectId,
    required String documentId,
    required ApprovalAction action,
    required String notes,
    required int belumDitandai,
    required int valid,
    required int tidakValid,
    required String otpMessage,
    required String docType,
    required String invType,
    required String projectName,
    required String companyName,
    required String date,
    required String bapNumber,
    OtpData? otpData,
    List<PageRouteInfo>? children,
  }) : super(
          OtpVerificationRoute.name,
          args: OtpVerificationRouteArgs(
            key: key,
            projectId: projectId,
            documentId: documentId,
            action: action,
            notes: notes,
            belumDitandai: belumDitandai,
            valid: valid,
            tidakValid: tidakValid,
            otpMessage: otpMessage,
            docType: docType,
            invType: invType,
            projectName: projectName,
            companyName: companyName,
            date: date,
            bapNumber: bapNumber,
            otpData: otpData,
          ),
          initialChildren: children,
        );

  static const String name = 'OtpVerificationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpVerificationRouteArgs>();
      return OtpVerificationPage(
        key: args.key,
        projectId: args.projectId,
        documentId: args.documentId,
        action: args.action,
        notes: args.notes,
        belumDitandai: args.belumDitandai,
        valid: args.valid,
        tidakValid: args.tidakValid,
        otpMessage: args.otpMessage,
        docType: args.docType,
        invType: args.invType,
        projectName: args.projectName,
        companyName: args.companyName,
        date: args.date,
        bapNumber: args.bapNumber,
        otpData: args.otpData,
      );
    },
  );
}

class OtpVerificationRouteArgs {
  const OtpVerificationRouteArgs({
    this.key,
    required this.projectId,
    required this.documentId,
    required this.action,
    required this.notes,
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    required this.otpMessage,
    required this.docType,
    required this.invType,
    required this.projectName,
    required this.companyName,
    required this.date,
    required this.bapNumber,
    this.otpData,
  });

  final Key? key;

  final String projectId;

  final String documentId;

  final ApprovalAction action;

  final String notes;

  final int belumDitandai;

  final int valid;

  final int tidakValid;

  final String otpMessage;

  final String docType;

  final String invType;

  final String projectName;

  final String companyName;

  final String date;

  final String bapNumber;

  final OtpData? otpData;

  @override
  String toString() {
    return 'OtpVerificationRouteArgs{key: $key, projectId: $projectId, documentId: $documentId, action: $action, notes: $notes, belumDitandai: $belumDitandai, valid: $valid, tidakValid: $tidakValid, otpMessage: $otpMessage, docType: $docType, invType: $invType, projectName: $projectName, companyName: $companyName, date: $date, bapNumber: $bapNumber, otpData: $otpData}';
  }
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}
