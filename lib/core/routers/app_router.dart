import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hk_circle/core/routers/auth_guard.dart';
import 'package:hk_circle/modules/approval/domain/models/approval_model.dart';
import 'package:hk_circle/modules/approval/presentation/pages/approval_page.dart';
import 'package:hk_circle/modules/approval/presentation/pages/otp_verification_page.dart';
import 'package:hk_circle/modules/document_preview/view/pages/document_preview_page.dart';
import 'package:hk_circle/modules/invoice_detail/view/pages/invoice_detail_page.dart';
import 'package:hk_circle/modules/profile/presentation/pages/profile_page.dart';

import '../../modules/dashboard/view/pages/dashboard_page.dart';
import '../../modules/login/view/pages/login_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
            page: LoginRoute.page,
            path: '/',
            initial: true,
            guards: [AuthGuard()]),
        AutoRoute(page: DashboardRoute.page, path: '/dashboard'),
        AutoRoute(page: ProfileRoute.page, path: '/profile'),
        AutoRoute(page: InvoiceDetailRoute.page, path: '/invoice-detail'),
        AutoRoute(page: ApprovalRoute.page, path: '/approval'),
        AutoRoute(page: DocumentPreviewRoute.page, path: '/document-preview'),
        AutoRoute(page: OtpVerificationRoute.page, path: '/otp-verification'),
      ];
}
