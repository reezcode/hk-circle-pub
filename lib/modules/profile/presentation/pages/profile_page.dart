import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/form/form.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/dashboard_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_event.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:remixicon/remixicon.dart';

@RoutePage()
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with DiCore, DiMixin {
  String _appVersion = 'Loading...';

  @override
  void initState() {
    super.initState();

    filterBloc.add(LoadFilterOptions());
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      if (mounted) {
        setState(() {
          _appVersion = packageInfo.version;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _appVersion = '1.0.0';
        });
      }
    }
  }

  String _getDivisionName(String? divisionCode, FilterState filterState) {
    if (divisionCode == null || divisionCode.isEmpty || divisionCode == '-') {
      return '-';
    }

    final division = filterState.divisiList
        .where((div) => div.divisiKode == divisionCode)
        .firstOrNull;

    return division?.divisiName ?? divisionCode;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      bloc: dashboardBloc,
      builder: (context, dashboardState) {
        return BlocBuilder<FilterBloc, FilterState>(
          bloc: filterBloc,
          builder: (context, filterState) {
            return Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.appBar,
                elevation: 0,
                title: Text('Profile', style: AppTextStyles.appBar),
                actions: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: context.rsP(mobile: 18)),
                    child: Icon(Remix.edit_line,
                        size: context.rsF(mobile: 24),
                        color: AppColors.textPrimary),
                  ),
                ],
                centerTitle: false,
              ),
              body: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        context.rsP(mobile: 24),
                        context.rsP(mobile: 24),
                        context.rsP(mobile: 24),
                        context.rsP(mobile: 100),
                      ),
                      child: Column(
                        children: [
                          _buildProfileCard(dashboardState, filterState),
                          24.vGap,
                          _buildPersonalInfoSection(dashboardState),
                          24.vGap,
                          _buildWorkInfoSection(dashboardState, filterState),
                          24.vGap,
                          _buildNotificationSection(dashboardState),
                          24.vGap,
                          _buildAppSettingsSection(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: _buildStickyLogoutButton(),
            );
          },
        );
      },
    );
  }

  Widget _buildProfileCard(DashboardState state, FilterState filterState) {
    final data = state.userProfile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.rsP(mobile: 24)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.gray300.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: context.rsW(mobile: 100),
                height: context.rsH(mobile: 100),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gray200,
                  border: Border.all(
                    color: AppColors.surface,
                    width: 4,
                  ),
                ),
                child: ClipOval(
                  child: Icon(
                    Remix.user_fill,
                    size: context.rsF(mobile: 50),
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              Positioned(
                bottom: 5,
                right: 5,
                child: Container(
                  width: context.rsW(mobile: 20),
                  height: context.rsH(mobile: 20),
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.surface,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
          16.vGap,
          Text(
            data!.fullName,
            style: AppTextStyles.title.copyWith(
              fontSize: context.rsF(mobile: 24),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          4.vGap,
          Text(
            '@${data.userName}',
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontSize: context.rsF(mobile: 16),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          16.vGap,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  height: context.rsH(mobile: 50), // Fixed height
                  padding: EdgeInsets.symmetric(
                      horizontal: context.rsP(mobile: 12),
                      vertical: context.rsP(mobile: 8)),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Remix.briefcase_fill,
                        size: context.rsF(mobile: 14),
                        color: AppColors.primary,
                      ),
                      6.hGap,
                      Expanded(
                        child: Text(
                          data.position,
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: context.rsF(mobile: 11),
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              12.hGap,
              Expanded(
                child: Container(
                  height: context.rsH(mobile: 50), // Fixed height
                  padding: EdgeInsets.symmetric(
                      horizontal: context.rsP(mobile: 12),
                      vertical: context.rsP(mobile: 8)),
                  decoration: BoxDecoration(
                    color: AppColors.info.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.info.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Remix.building_line,
                        size: context.rsF(mobile: 14),
                        color: AppColors.info,
                      ),
                      6.hGap,
                      Expanded(
                        child: Text(
                          _getDivisionName(data.divisionCode, filterState),
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.info,
                            fontWeight: FontWeight.w600,
                            fontSize: context.rsF(mobile: 11),
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2, // Allow 2 lines for division name too
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoSection(DashboardState state) {
    final data = state.userProfile;
    if (data == null) return const SizedBox.shrink();

    return _buildInfoSection(
      title: 'Personal Information',
      icon: Remix.user_line,
      items: [
        _buildInfoRow('Full Name', data.fullName),
        _buildInfoRow('Username', data.userName),
        _buildInfoRow('Email', data.email),
        _buildInfoRow('Phone', data.phoneNumber),
        _buildInfoRow('Mobile Phone', data.mobilePhoneNumber),
        _buildInfoRow('Address', data.address),
      ],
    );
  }

  Widget _buildWorkInfoSection(DashboardState state, FilterState filterState) {
    final data = state.userProfile;
    if (data == null) return const SizedBox.shrink();

    final divisionName = _getDivisionName(data.divisionCode, filterState);

    return _buildInfoSection(
      title: 'Work Information',
      icon: Remix.briefcase_line,
      items: [
        _buildInfoRow('Position', data.position),
        _buildInfoRow('Division', divisionName),
        _buildInfoRow('User Type', data.userType),
        _buildInfoRow('Job Type', data.jobType),
      ],
    );
  }

  Widget _buildNotificationSection(DashboardState state) {
    final data = state.userProfile;
    if (data == null) return const SizedBox.shrink();

    return _buildInfoSection(
      title: 'Notifications & Pending Tasks',
      icon: Remix.notification_line,
      items: [
        _buildInfoRow('Unverified Park Invoice', data.unverifiedParkInvoice),
        _buildInfoRow('Unverified Post Invoice', data.unverifiedPostInvoice),
      ],
    );
  }

  Widget _buildAppSettingsSection() {
    return _buildInfoSection(
      title: 'Application Settings',
      icon: Remix.settings_line,
      items: [
        _buildActionRow(
          'App Version',
          _appVersion,
          onTap: () {
            // TODO: Show app info
          },
        ),
        _buildActionRow(
          'Privacy Policy',
          'View Policy',
          onTap: () {
            // TODO: Show privacy policy
          },
        ),
        _buildActionRow(
          'Terms of Service',
          'View Terms',
          onTap: () {
            // TODO: Show terms of service
          },
        ),
      ],
    );
  }

  Widget _buildStickyLogoutButton() {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 24)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: AppButton(
          text: 'Logout',
          onPressed: () => _handleLogout(),
          width: double.infinity,
          type: AppButtonType.primary,
          backgroundColor: AppColors.error,
        ),
      ),
    );
  }

  Widget _buildInfoSection({
    required String title,
    required IconData icon,
    required List<Widget> items,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.rsP(mobile: 20)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.gray300.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: context.rsW(mobile: 40),
                height: context.rsH(mobile: 40),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  size: context.rsF(mobile: 20),
                  color: AppColors.primary,
                ),
              ),
              12.hGap,
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.subtitle.copyWith(
                    fontSize: context.rsF(mobile: 18),
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          16.vGap,
          ...items,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.rsP(mobile: 12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: context.rsW(mobile: 120),
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
                fontSize: context.rsF(mobile: 13),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          8.hGap,
          Text(
            ':',
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontSize: context.rsF(mobile: 13),
            ),
          ),
          8.hGap,
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.body.copyWith(
                color: AppColors.textPrimary,
                fontSize: context.rsF(mobile: 13),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow(String label, String action, {VoidCallback? onTap}) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.rsP(mobile: 12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.rsP(mobile: 4)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: context.rsW(mobile: 120),
                child: Text(
                  label,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: context.rsF(mobile: 13),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              8.hGap,
              Text(
                ':',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: context.rsF(mobile: 13),
                ),
              ),
              8.hGap,
              Expanded(
                child: Text(
                  action,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.primary,
                    fontSize: context.rsF(mobile: 13),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (onTap != null)
                Icon(
                  Remix.arrow_right_s_line,
                  size: context.rsF(mobile: 16),
                  color: AppColors.textSecondary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Logout',
          style: AppTextStyles.title.copyWith(
            fontSize: context.rsF(mobile: 18),
          ),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: AppTextStyles.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          AppButton(
            text: 'Logout',
            onPressed: () {
              loginLocalDatasource.clearToken().then((_) {
                routerService.replaceAll([LoginRoute()]);
              });
            },
            type: AppButtonType.primary,
            backgroundColor: AppColors.error,
          ),
        ],
      ),
    );
  }
}
