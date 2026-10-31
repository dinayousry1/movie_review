import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Circular avatar showing the initials of [name].
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.name, this.radius = 20, this.gold = true});

  final String name;
  final double radius;
  final bool gold;

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty);
    if (parts.isEmpty) return '?';
    return parts.take(2).map((part) => part[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: gold ? AppColors.goldGradient : null,
        color: gold ? null : AppColors.cardLight,
      ),
      child: Text(
        _initials,
        style: TextStyle(
          color: gold ? AppColors.background : AppColors.text,
          fontWeight: FontWeight.w800,
          fontSize: radius * 0.75,
        ),
      ),
    );
  }
}
