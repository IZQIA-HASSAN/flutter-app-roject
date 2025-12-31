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
      backgroundColor: Color.fromARGB(255, 6, 138, 116),
      elevation: 1,
      foregroundColor: Colors.black87,
      actions: actions, // ✅ now supported
    );
  }
}
