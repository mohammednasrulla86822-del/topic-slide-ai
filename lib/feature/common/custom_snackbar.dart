import 'package:flutter/material.dart';

class CustomSnackbar {
  static void show(BuildContext context, String message, {bool error = false}) {
    final snackBar = SnackBar(
      backgroundColor: error ? Colors.redAccent : Colors.green[600],
      elevation: 6,
      duration: Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      content: Row(
        children: [
          Icon(error ? Icons.error : Icons.check_circle, color: Colors.white),
          SizedBox(width: 12),
          Expanded(child: Text(message, style: TextStyle(color: Colors.white))),
        ],
      ),
    );
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
