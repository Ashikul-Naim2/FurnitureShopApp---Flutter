import 'package:flutter/material.dart';

Widget buildNavItem(IconData icon, String label, VoidCallback onTap) {
  return InkWell(
    onTap: onTap,
    child: SizedBox(
      width: 70,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 30, color: Color(0xFF547678)), // Bigger icon
          SizedBox(height: 3),
          Text(label, style: TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );
}
