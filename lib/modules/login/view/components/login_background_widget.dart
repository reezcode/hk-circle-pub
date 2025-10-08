import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/gen/assets.gen.dart';
import 'package:hk_circle/gen/strings.dart';

class LoginBackgroundWidget extends StatelessWidget {
  const LoginBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.imgBanner.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.textPrimary.withValues(alpha: 0.3),
              AppColors.textPrimary.withValues(alpha: 0.7),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: context.rsP(mobile: 32)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  Assets.icons.icLogoFooter.path,
                  height: context.rsH(mobile: 60),
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.image_not_supported, size: 60);
                  },
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: context.rsP(mobile: 32)),
                  child: Column(
                    children: [
                      Text(
                        t.strings.login.description.line1,
                        style: AppTextStyles.smallOnPrimary,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        t.strings.login.description.line2,
                        style: AppTextStyles.smallOnPrimary,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        t.strings.login.description.line3,
                        style: AppTextStyles.smallOnPrimary,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
