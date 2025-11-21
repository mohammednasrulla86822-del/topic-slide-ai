import 'package:flutter/material.dart';
import '../../config/theme/app_colors.dart';

class LogoHeader extends StatelessWidget {
  final double size;
  final Color? color;

  const LogoHeader({Key? key, this.size = 36, this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'TopicSlide',
          style: TextStyle(
            fontSize: size,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.primary,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
