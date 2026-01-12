import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      // -------------- ФОН --------------
      // цвет фона всех экранов
      scaffoldBackgroundColor: AppColors.background,

      // -------------- ОСНОВНОЙ ЦВЕТ --------------
      primaryColor: AppColors.primary,

      // -------------- ШАПКА --------------
      appBarTheme: const AppBarTheme(
        // фон
        backgroundColor: AppColors.primary,

        // цвет текста и иконок
        foregroundColor: AppColors.todayText,

        // тень
        elevation: 0,
      ),

      // -------------- ТЕКСТ --------------
      textTheme: const TextTheme(
        // основной текст
        bodyMedium: TextStyle(color: AppColors.textPrimary, fontSize: 16),

        // второстепенный текст (дни недели, подписи)
        bodySmall: TextStyle(color: AppColors.textSecondary, fontSize: 14),
      ),

      // -------------- ИКОНКИ --------------
      // цвет по умолчанию
      iconTheme: const IconThemeData(color: AppColors.primaryDark),

      // -------------- ТЕКСТОВЫЕ КНОПКИ --------------
      // оформление
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          // цвет текста
          foregroundColor: AppColors.primaryDark,
        ),
      ),
    );
  }
}
