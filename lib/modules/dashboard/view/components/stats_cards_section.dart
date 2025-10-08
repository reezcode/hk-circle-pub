import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/modules/dashboard/view/components/stats_card.dart';

class StatsCardsSection extends StatelessWidget {
  final String totalCount;
  final String inProgressCount;
  final String completedCount;
  final String type;

  const StatsCardsSection({
    super.key,
    required this.totalCount,
    required this.inProgressCount,
    required this.completedCount,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: context.rsP(mobile: 12),
      children: [
        Expanded(
          flex: 7,
          child: StatsCard(
            title: 'Total $type Inv',
            count: totalCount,
            color: Colors.blue,
          ),
        ),
        Expanded(
          flex: 7,
          child: StatsCard(
            title: 'Menunggu Verifikasi',
            count: inProgressCount,
            color: const Color(0xFFEF4444), // Red color from UI
          ),
        ),
      ],
    );
  }
}
