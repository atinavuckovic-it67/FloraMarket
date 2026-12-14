import 'package:flutter/material.dart';

class RoleBadge extends StatelessWidget {
  final String role; // 'guest', 'user', 'admin'

  const RoleBadge({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;
    String label;
    IconData icon;

    switch (role) {
      case 'admin':
        bg = Colors.red.shade100;
        text = Colors.red.shade900;
        label = 'Administrator';
        icon = Icons.admin_panel_settings_rounded;
        break;
      case 'user':
        bg = Colors.green.shade100;
        text = Colors.green.shade900;
        label = 'Registrovani kupac';
        icon = Icons.verified_user_rounded;
        break;
      default:
        bg = Colors.orange.shade100;
        text = Colors.orange.shade900;
        label = 'Gost';
        icon = Icons.person_outline_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: text),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: text,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
