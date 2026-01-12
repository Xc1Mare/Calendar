import 'package:flutter/material.dart';

class AppColors {
  // -------------- ОСНОВНЫЕ ЦВЕТА --------------
  // основной цвет
  static const Color primary = Color(0xFF4CAF50);

  // акценты
  static const Color primaryDark = Color(0xFF388E3C);

  // hover
  static const Color primaryLight = Color(0xFFC8E6C9);

  // -------------- ФОНЫ --------------
  // фон задника
  static const Color background = Color(0xFFF9FBF9);

  // фон ячеек дня
  static const Color surface = Color(0xFFFFFFFF);

  // -------------- ТЕКСТ --------------
  // основной текст
  static const Color textPrimary = Color(0xFF263238);

  // второстепенный текст (дни недели, подписи)
  static const Color textSecondary = Color(0xFF607D8B);

  // -------------- КАЛЕНДАРЬ --------------
  // выделеный день
  static const Color todayBackground = primary;

  // цвет текста выделенго дня
  static const Color todayText = Color(0xFFFFFFFF);

  // цвет текста других дней
  static const Color dayText = textPrimary;

  // цвет месяца
  static const Color headerText = primaryDark;
}
