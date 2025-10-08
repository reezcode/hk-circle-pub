import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/form/form.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/gen/assets.gen.dart';
import 'package:hk_circle/gen/strings.dart';
import 'package:hk_circle/modules/login/view/bloc/login_bloc.dart';
import 'package:hk_circle/modules/login/view/components/login_background_widget.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with DiCore, DiMixin {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      bloc: loginBloc,
      builder: (context, state) {
        return BlocListener<LoginBloc, LoginState>(
          bloc: loginBloc,
          listener: (context, state) {
            if (state is LoginSuccess) {
              routerService.replace(const DashboardRoute());
            }
          },
          child: Scaffold(
            body: Stack(children: [
              LoginBackgroundWidget(),
              DraggableScrollableSheet(
                initialChildSize: 0.7,
                minChildSize: 0.7,
                maxChildSize: 0.9,
                builder: (context, scrollController) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.textPrimary.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: context.rsP(mobile: 12)),
                          height: context.rsH(mobile: 4),
                          width: context.rsW(mobile: 40),
                          decoration: BoxDecoration(
                            color: AppColors.disabled,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            controller: scrollController,
                            padding: EdgeInsets.all(context.rsP(mobile: 24)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                16.vGap,
                                Text(
                                  t.strings.login.title,
                                  style: AppTextStyles.title,
                                  textAlign: TextAlign.center,
                                ),
                                4.vGap,
                                Text(
                                  t.strings.login.subtitle,
                                  style: AppTextStyles.description,
                                  textAlign: TextAlign.center,
                                ),
                                32.vGap,
                                RsTextField(
                                  controller: _usernameController,
                                  hintText: t.strings.login.username,
                                  label: '',
                                  prefixIcon: Remix.user_3_line,
                                  isEnabled: state is! LoginLoading,
                                ),
                                16.vGap,
                                RsPasswordField(
                                  controller: _passwordController,
                                  label: '',
                                  hintText: t.strings.login.password,
                                  prefixIcon: Remix.lock_password_line,
                                  isEnabled: state is! LoginLoading,
                                ),
                                24.vGap,
                                AppButton.primaryButton(
                                  text: t.strings.login.loginButton,
                                  onPressed: (state is LoginLoading)
                                      ? null
                                      : () {
                                          loginBloc.add(LoginButtonPressed(
                                            username: _usernameController.text,
                                            password: _passwordController.text,
                                          ));
                                        },
                                  state: (state is LoginLoading)
                                      ? AppButtonState.loading
                                      : AppButtonState.enabled,
                                  width: double.infinity,
                                ),
                                24.vGap,
                                Center(
                                  child: Text(
                                    t.strings.login.footer,
                                    style: AppTextStyles.small,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                16.vGap,
                                Center(
                                  child: Image.asset(
                                    Assets.icons.icLogo.path,
                                    height: context.rsH(mobile: 18),
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(Icons.image_not_supported,
                                          size: 18);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )
            ]),
          ),
        );
      },
    );
  }
}
