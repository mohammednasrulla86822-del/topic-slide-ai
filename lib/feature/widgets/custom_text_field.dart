import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final bool enableToggle;
  final ValueChanged<String?>? onChanged;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.enableToggle = true,
    this.onChanged,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr, // Force LTR
      child: TextField(
        controller: widget.controller,
        obscureText: widget.obscureText ? _obscure : false,
        textDirection: TextDirection.ltr, // Prevent reverse typing
        textAlign: TextAlign.left,
        decoration: InputDecoration(
          labelText: widget.label,
          labelStyle: const TextStyle(fontSize: 14),
          suffixIcon: widget.obscureText && widget.enableToggle
              ? IconButton(
            icon: Icon(
                _obscure ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _obscure = !_obscure),
          )
              : null,
        ),
        onChanged: widget.onChanged,
      ),
    );
  }
}
