import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class AppFont {
  TextStyle get primary => const TextStyle(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w300,
        fontSize: 16,
      );
}

extension ColorStyle on TextStyle {
  TextStyle get white => copyWith(color: AppColors.textPrimary);
  TextStyle get secondary => copyWith(color: AppColors.textSecondary);
}

extension WeightStyle on TextStyle {
  TextStyle get bold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w500);
  TextStyle get lite => copyWith(fontWeight: FontWeight.w200);
}

extension SizeStyle on TextStyle {
  TextStyle get large => copyWith(fontSize: 26);
  TextStyle get medium => copyWith(fontSize: 14);
  TextStyle get small => copyWith(fontSize: 10);
}

