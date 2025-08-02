import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onChanged;

  const SearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      cursorColor: Colors.white,
      decoration: const InputDecoration(
        hintText: 'Find a team',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
      ),
      style: const TextStyle(color: Colors.white, fontSize: 18),
      onChanged: onChanged,
    );
  }
}
