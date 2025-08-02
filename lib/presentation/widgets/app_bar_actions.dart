import 'package:flutter/material.dart';

class AppBarActions extends StatelessWidget {
  final bool isSearching;
  final VoidCallback onSearchPressed;
  final VoidCallback onClearPressed;

  const AppBarActions({
    super.key,
    required this.isSearching,
    required this.onSearchPressed,
    required this.onClearPressed,
  });

  @override
  Widget build(BuildContext context) {
    return isSearching
        ? IconButton(
            onPressed: onClearPressed,
            icon: const Icon(Icons.clear, color: Colors.white),
          )
        : IconButton(
            onPressed: onSearchPressed,
            icon: const Icon(Icons.search, color: Colors.white),
          );
  }
}
