import 'package:flutter/material.dart';
import '../../core/l10n/l10n.dart';

class CategoryStyle {
  final IconData icon;
  final Color color;
  final Color softColor;
  final List<Color> gradient;

  const CategoryStyle(this.icon, this.color, this.softColor, this.gradient);
}

const List<String> kCategories = ['Yemek', 'Temizlik', 'El İşi', 'Diğer'];

CategoryStyle categoryStyle(String category) {
  switch (category) {
    case 'Yemek':
      return const CategoryStyle(
        Icons.restaurant_rounded,
        Color(0xFFF57C00),
        Color(0xFFFFF3E0),
        [Color(0xFFFFB74D), Color(0xFFF57C00)],
      );
    case 'Temizlik':
      return const CategoryStyle(
        Icons.cleaning_services_rounded,
        Color(0xFF0288D1),
        Color(0xFFE1F5FE),
        [Color(0xFF4FC3F7), Color(0xFF0288D1)],
      );
    case 'El İşi':
      return const CategoryStyle(
        Icons.palette_rounded,
        Color(0xFF8E24AA),
        Color(0xFFF3E5F5),
        [Color(0xFFBA68C8), Color(0xFF8E24AA)],
      );
    default:
      return const CategoryStyle(
        Icons.volunteer_activism_rounded,
        Color(0xFF00897B),
        Color(0xFFE0F2F1),
        [Color(0xFF4DB6AC), Color(0xFF00897B)],
      );
  }
}

String categoryName(String category) {
  switch (category) {
    case 'Yemek':
      return L10n.t('cat_yemek');
    case 'Temizlik':
      return L10n.t('cat_temizlik');
    case 'El İşi':
      return L10n.t('cat_el_isi');
    case 'Diğer':
    default:
      return L10n.t('cat_diger');
  }
}