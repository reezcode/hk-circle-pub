import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:remixicon/remixicon.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(
          horizontal: context.rsP(mobile: 8),
          vertical: context.rsP(mobile: 16)),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Remix.file_list_2_line,
            size: context.rsF(mobile: 64),
            color: Colors.grey.withValues(alpha: 0.5),
          ),
          Text(
            'No Data Available',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: context.rsF(mobile: 16),
              color: Colors.grey.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}
