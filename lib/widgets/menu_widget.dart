import 'package:flutter/material.dart';

class MenuWidget extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback? onTap;
  const MenuWidget(
      {
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    this.onTap
      }
      );

  @override
  State<MenuWidget> createState() => _MenuWidgetState();
}

class _MenuWidgetState extends State<MenuWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        children: [
          Container(
            decoration:BoxDecoration(
                color: Colors.blue.shade900.withValues(
                  alpha: 0.2,
                ),
                borderRadius: BorderRadius.circular(45),
            ),
            padding: EdgeInsets.all(8),
            child: Icon(
              widget.icon,
              color: widget.color,
              size: 35,
            ),
          ),
          Text(widget.title),
      
        ],
      ),
    );
  }
}
