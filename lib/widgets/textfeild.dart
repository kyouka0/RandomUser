import 'package:flutter/material.dart';

class TextfeildWidget extends StatelessWidget {
  final TextEditingController controller;
  final String lable;
  final Icon prefix;

  const TextfeildWidget({
    super.key,
    required this.controller,
    required this.lable,
    required this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "please enter this field";
        }
        return null;
      },
      decoration: InputDecoration(
        label: Text(lable),
        prefix: prefix,
        border: OutlineInputBorder(),
      ),
    );
  }
}
