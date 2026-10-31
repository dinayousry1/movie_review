// import 'package:flutter/material.dart';

// abstract final class AppColors {
//   static const background = Color(0xFF10131C);
//   static const card = Color(0xFF1C2230);
//   static const primary = Color(0xFFF5B942);
//   static const accent = Color(0xFFE94F64);
//   static const text = Color(0xFFFFFFFF);

//   static const textSecondary = Color(0xFF9AA3B5);
//   static const divider = Color(0xFF2A3142);
//   static const cardLight = Color(0xFF252C3D);

//   static const goldGradient = LinearGradient(
//     colors: [Color(0xFFF8CB6A), primary],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );
// }

import 'package:flutter/material.dart';

abstract final class AppColors {
  static const background = Color(0xFFFFF8F3);
  static const card = Color(0xFFFFFFFF);
  static const primary = Color(0xFF2878A8);
  static const accent = Color(0xFFFF8066);
  static const text = Color(0xFF263746);

  static const textSecondary = Color(0xFF82909B);
  static const divider = Color(0xFFF2E5DC);
  static const cardLight = Color(0xFFEAF4FA);

  static const ratingGold = Color(0xFFF5B942);

  static const goldGradient = LinearGradient(
    colors: [Color(0xFFFFD477), ratingGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const primaryGradient = LinearGradient(
    colors: [Color(0xFF55A5D0), primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
