import 'package:flutter/material.dart';

class InfoBoxWidget extends StatelessWidget {
  final String title;
  final Color backgroundColor;
  final Color textColor;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const InfoBoxWidget({
    super.key,
    required this.title,
    this.backgroundColor = Colors.green,
    this.textColor = Colors.white,
    this.width = 300,
    this.height = 200,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
