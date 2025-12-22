import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 28,
          ),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
      backgroundColor: Colors.white,
      elevation: 1,
      foregroundColor: Colors.black87,
      actions: actions, // ✅ now supported
    );
  }
}
