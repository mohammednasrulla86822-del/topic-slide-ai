import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';

class SocialButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget icon;
  final Color bgColor;

  const SocialButton({
    required this.onTap,
    required this.icon,
    required this.bgColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          height: 46,
          width: 60,
          alignment: Alignment.center,
          child: icon,
        ),
      ),
    );
  }
}
