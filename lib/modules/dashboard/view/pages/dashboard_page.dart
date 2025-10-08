import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/gen/strings.dart';
import 'package:hk_circle/modules/dashboard/view/sections/home_section.dart';
import 'package:hk_circle/modules/dashboard/view/sections/notifications_section.dart';
import 'package:hk_circle/modules/dashboard/view/sections/park_invoice_section.dart';
import 'package:hk_circle/modules/dashboard/view/sections/post_invoice_section.dart';
import 'package:hk_circle/modules/dashboard/view/sections/project_section.dart';
import 'package:remixicon/remixicon.dart';

import '../bloc/dashboard_bloc.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with DiCore, DiMixin {
  @override
  void initState() {
    dashboardBloc.add(DashboardInitialized());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      bloc: dashboardBloc,
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.surface,
          extendBody: true,
          appBar: _buildAppBar(state.title),
          body: _buildBody(state.currentTabIndex),
          bottomNavigationBar: _buildBottomNavigationBar(
            state.currentTabIndex,
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(String title) {
    return AppBar(
      backgroundColor: AppColors.appBar,
      elevation: 0,
      title: Padding(
        padding: EdgeInsets.only(left: context.rsP(mobile: 4)),
        child: Text(title,
            style: AppTextStyles.appBar.copyWith(fontWeight: FontWeight.w600)),
      ),
      centerTitle: false,
      actions: [
        GestureDetector(
          onTap: () {
            routerService.push(const ProfileRoute());
          },
          child: Container(
            margin: EdgeInsets.only(right: context.rsP(mobile: 16)),
            width: context.rsW(mobile: 40),
            height: context.rsH(mobile: 40),
            child: Icon(
              Remix.user_3_fill,
              size: context.rsF(mobile: 24),
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody(int currentTabIndex) {
    switch (currentTabIndex) {
      case 0:
        return HomeSection();
      case 1:
        return ProjectSection();
      case 2:
        return ParkInvoiceSection();
      case 3:
        return PostInvoiceSection();
      case 4:
        return NotificationsSection();
      default:
        return HomeSection();
    }
  }

  Widget _buildBottomNavigationBar(int currentTabIndex) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
              left: context.rsP(mobile: 8),
              right: context.rsP(mobile: 8),
              top: context.rsP(mobile: 6)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildNavItem(
                context: context,
                index: 0,
                icon: Remix.home_line,
                activeIcon: Remix.home_fill,
                label: t.strings.dashboard.navigation.beranda,
                isActive: currentTabIndex == 0,
              ),
              _buildNavItem(
                context: context,
                index: 1,
                icon: Remix.building_2_line,
                activeIcon: Remix.building_2_fill,
                label: t.strings.dashboard.navigation.project,
                isActive: currentTabIndex == 1,
              ),
              _buildNavItem(
                context: context,
                index: 2,
                icon: Remix.task_line,
                activeIcon: Remix.file_list_fill,
                label: t.strings.dashboard.navigation.parkInvoice,
                isActive: currentTabIndex == 2,
              ),
              _buildNavItem(
                context: context,
                index: 3,
                icon: Remix.shield_line,
                activeIcon: Remix.shield_check_fill,
                label: t.strings.dashboard.navigation.postInvoice,
                isActive: currentTabIndex == 3,
              ),
              _buildNavItem(
                context: context,
                index: 4,
                icon: Remix.notification_line,
                activeIcon: Remix.notification_fill,
                label: t.strings.dashboard.navigation.notification,
                isActive: currentTabIndex == 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isActive,
  }) {
    return GestureDetector(
      onTap: () {
        dashboardBloc.add(DashboardTabChanged(index));
      },
      child: Container(
        width: context.rsW(mobile: 75),
        padding: EdgeInsets.symmetric(vertical: context.rsP(mobile: 8)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              size: context.rsF(mobile: 24),
              color: AppColors.error,
            ),
            Text(
              label,
              style: AppTextStyles.xSmall.copyWith(
                fontSize: context.rsF(mobile: 10),
                color: isActive ? AppColors.error : AppColors.textSecondary,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
