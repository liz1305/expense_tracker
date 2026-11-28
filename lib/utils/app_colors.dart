import 'package:material_ui/material_ui.dart';

bool _isDark(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

// Page background
Color appBackground(BuildContext context) =>
    _isDark(context) ? const Color(0xFF121212) : const Color(0xFFF4F6F8);

// Cards, rows and input fields
Color appCard(BuildContext context) =>
    _isDark(context) ? const Color(0xFF1E1E1E) : Colors.white;