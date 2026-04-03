import 'package:flutter/material.dart';

class DashboardItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String lasttitle;
  final Color color;
  final IconData icon;

  const DashboardItem({
    super.key, 
    required this.title, 
    required this.subtitle, 
    required this.lasttitle, 
    required this.icon, 
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
               Icon(icon, size: 14, color: color,),
              const SizedBox(width: 8),
              Text(
                title,
                style:  TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
           Text(
            subtitle,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
           Text(
            lasttitle,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}