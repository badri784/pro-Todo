import 'package:flutter/material.dart';

class FloatingActionBottomWidget extends StatelessWidget {
  const FloatingActionBottomWidget({
    super.key,
    required this.icon,
    required this.onPressed,
    this.heroTag = 'note_fab',
  });
  final IconData icon;
  final VoidCallback onPressed;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: heroTag,
      onPressed: onPressed,
      backgroundColor: const Color(0xFF234A27),
      child: Icon(icon, color: Colors.white),
    );
  }
}
