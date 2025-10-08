import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/ui_kit.dart';

class SearchFilterBar extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onSearchChanged;
  final VoidCallback? onFilterPressed;
  final bool hasActiveFilters;

  const SearchFilterBar({
    super.key,
    this.controller,
    this.onSearchChanged,
    this.onFilterPressed,
    this.hasActiveFilters = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.rsP(mobile: 16),
              vertical: context.rsP(mobile: 12),
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.disabled.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onChanged: onSearchChanged,
                    decoration: InputDecoration(
                      hintText: 'Cari proyek',
                      hintStyle: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Remix.search_2_line,
                  color: AppColors.primary,
                  size: ResponsiveUtils.getResponsiveIconSize(
                    context,
                    mobile: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12),
        GestureDetector(
          onTap: onFilterPressed,
          child: Container(
            padding: EdgeInsets.all(
              context.rsP(mobile: 12),
            ),
            decoration: BoxDecoration(
              color: hasActiveFilters
                  ? AppColors.primary.withValues(alpha: 0.1)
                  : AppColors.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: hasActiveFilters
                    ? AppColors.primary
                    : AppColors.disabled.withValues(alpha: 0.3),
              ),
            ),
            child: Stack(
              children: [
                Icon(
                  Remix.filter_2_fill,
                  color:
                      hasActiveFilters ? AppColors.primary : AppColors.primary,
                  size: ResponsiveUtils.getResponsiveIconSize(
                    context,
                    mobile: 20,
                  ),
                ),
                if (hasActiveFilters)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
