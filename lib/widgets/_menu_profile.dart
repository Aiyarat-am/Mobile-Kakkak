import 'package:flutter/material.dart';
import 'package:mobile_kakkak/constant/my_constant.dart';

class MenuProfile extends StatelessWidget {
  final String title;
  final IconData iconData;
  final VoidCallback onTap;
  final bool isLogout;
  final IconData trailingIconData;

  const MenuProfile({
    super.key,
    required this.title,
    required this.iconData,
    required this.onTap,
    this.isLogout = false,
    this.trailingIconData = Icons.arrow_forward_ios,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.08 * 255).round()),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            /// Icon
            Icon(
              iconData,
              color: isLogout ? dangerColor : primaryColor,
              size: 24,
            ),

            const SizedBox(width: 14),

            /// Title
            Expanded(
              child: Text(
                title,
                style: isLogout ? dangerStyle : menuStyle,
              ),
            ),

            /// Trailing Icon
            Icon(
              trailingIconData,
              size: 18,
              color: isLogout ? dangerColor : subTextColor,
            ),
          ],
        ),
      ),
    );
  }
}
