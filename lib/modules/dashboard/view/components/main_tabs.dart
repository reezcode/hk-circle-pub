import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';

class MainTabs extends StatelessWidget {
  final int selectedIndex;
  final List<String> tabs;
  final Function(int) onTabChanged;

  const MainTabs({
    super.key,
    required this.selectedIndex,
    required this.tabs,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: context.rsH(mobile: 60),
          padding: EdgeInsets.all(context.rsP(mobile: 4)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final tabWidth = constraints.maxWidth / tabs.length;
              final leftPosition = tabWidth * selectedIndex;

              return Stack(
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.fastEaseInToSlowEaseOut,
                    left: leftPosition,
                    width: tabWidth,
                    top: 0,
                    bottom: 0,
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          height: context.rsH(mobile: 45),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                          ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: context.rsH(mobile: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: tabs.asMap().entries.map((entry) {
                      final index = entry.key;
                      final tab = entry.value;
                      final isSelected = selectedIndex == index;

                      return Expanded(
                        child: GestureDetector(
                          onTap: () => onTabChanged(index),
                          child: Stack(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeInOut,
                                padding: EdgeInsets.symmetric(
                                    vertical: context.rsP(mobile: 12)),
                                child: Center(
                                  child: AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: AppTextStyles.heading3.copyWith(
                                      fontSize: context.rsF(mobile: 14),
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w300,
                                    ),
                                    child: Text(tab),
                                  ),
                                ),
                              ),
                              if (!isSelected)
                                Positioned(
                                  bottom: 4,
                                  left: 0,
                                  right: 0,
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    height: context.rsH(mobile: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
