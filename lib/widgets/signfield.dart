import 'package:flutter/material.dart';

class Signfield extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData prefix;
  final String? Function(String?) validator;

  const Signfield({
    super.key,
    required this.controller,
    required this.label,
    required this.prefix,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        label: Text(label),
        prefix: Icon(prefix),
        border: OutlineInputBorder(),
      ),
    );
  }
}
