import 'package:flutter/material.dart';

class EventAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onEdit;

  const EventAppBar({super.key, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Image.asset(
          'assets/images/back.png',
          width: 32,
        ),
      ),
      title: const Text(
        'Event details',
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        IconButton(
          onPressed: onEdit,
          icon: Image.asset(
            'assets/images/edit.png',
            width: 32,
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: Image.asset(
            'assets/images/delete.png',
            width: 32,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}