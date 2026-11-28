import 'package:material_ui/material_ui.dart';

IconData categoryIcon(String category) {
  switch (category) {
    case 'Food':
      return Icons.restaurant;
    case 'Transport':
      return Icons.directions_car;
    case 'Shopping':
      return Icons.shopping_bag;
    case 'Bills':
      return Icons.receipt_long;
    case 'Gift':
      return Icons.card_giftcard;
    default:
      return Icons.category;
  }
}

Color categoryColor(String category) {
  switch (category) {
    case 'Food':
      return Colors.orange;
    case 'Transport':
      return Colors.blue;
    case 'Shopping':
      return Colors.pink;
    case 'Bills':
      return Colors.purple;
    case 'Gift':
      return Colors.green;
    default:
      return Colors.blueGrey;
  }
}

String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${d.day} ${months[d.month - 1]}';
}