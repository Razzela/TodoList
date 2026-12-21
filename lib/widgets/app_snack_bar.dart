import 'package:flutter/material.dart';

// показывает SnackBar: зеленый при успехе, красный при ошибке
void showAppSnackBar(BuildContext context, String text, bool isSuccess) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(16),
      backgroundColor: isSuccess ? Color(0xFF66A859) : Color(0xFFDB4F3F),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Row(
        children: [
          Icon(
            isSuccess ? Icons.check : Icons.error_outline,
            color: Colors.white,
            size: 28,
          ),
          SizedBox(width: 16),
          Text(text, style: TextStyle(fontSize: 18, color: Colors.white)),
        ],
      ),
    ),
  );
}