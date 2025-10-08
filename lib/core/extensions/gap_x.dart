import 'package:flutter/material.dart';

/// Gap extensions using logical pixels (dp) instead of ScreenUtil
/// This provides better tablet and desktop support
extension GapX on int {
  Widget get vGap => SizedBox(height: toDouble());
  Widget get hGap => SizedBox(width: toDouble());
}

extension GapX2 on double {
  Widget get vGap => SizedBox(height: this);
  Widget get hGap => SizedBox(width: this);
}

extension GapWidget on Widget {
  Widget get gT16 => Column(children: [SizedBox(height: 16), this]);

  Widget get gT32 => Column(children: [SizedBox(height: 32), this]);

  Widget get gB16 => Column(children: [this, SizedBox(height: 16)]);

  Widget get gV16 =>
      Column(children: [SizedBox(height: 16), this, SizedBox(height: 16)]);

  Widget get gH4 => Column(children: [this, SizedBox(height: 4)]);

  Widget get gH8 => Column(children: [this, SizedBox(height: 8)]);

  Widget get gH12 => Column(children: [this, SizedBox(height: 12)]);

  Widget get gH16 => Column(children: [this, SizedBox(height: 16)]);

  Widget gH(double value) => Column(children: [this, SizedBox(height: value)]);
}
