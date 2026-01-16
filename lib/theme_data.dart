import 'package:flutter/material.dart';

class ThemeColors {
  static const primaryColor = Color(0xFFE53935);

  static const backgroundColor = Color(0xFF1B1E25);
  static const surfaceColor = Color(0xFF292B33);

  static const textPrimary = Color(0xFFEDEDED);
  static const textSecondary = Color(0xFF9E9E9E);

  static const inputFieldBackground = Color(0xFF30323B);

  static const expandedTileBackground = Color(0xFF202127);

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // Color scheme
      colorScheme: ColorScheme.dark(
        primary: ThemeColors.primaryColor,
        secondary: ThemeColors.primaryColor,
        surface: ThemeColors.backgroundColor,
        onPrimary: Colors.white,
        onSurface: ThemeColors.textPrimary,
      ),

      //Scaffold
      scaffoldBackgroundColor: ThemeColors.backgroundColor,
      //AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: ThemeColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: ThemeColors.textPrimary),
      ),

      //Card
      cardTheme: CardThemeData(
        color: ThemeColors.surfaceColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8),
      ),

      //Bottone
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ThemeColors.primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeColors.surfaceColor,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      //Floating Action Button
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ThemeColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      //ListTile
      listTileTheme: ListTileThemeData(
        iconColor: ThemeColors.textSecondary,
        textColor: ThemeColors.textPrimary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),

      //Text
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          color: ThemeColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: TextStyle(
          color: ThemeColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: ThemeColors.textPrimary,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: ThemeColors.textSecondary,
          fontSize: 14,
        ),
        labelMedium: TextStyle(
          color: ThemeColors.textSecondary,
          fontSize: 12,
        ),
      ),

      //Divider
      dividerTheme: const DividerThemeData(
        color: Color(0xFF444650),
        thickness: 1,
      ),

      //Icon
      iconTheme: const IconThemeData(
        color: ThemeColors.textSecondary,
        size: 24,
      ),

      //BottomNavigationBar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ThemeColors.surfaceColor,
        selectedItemColor: ThemeColors.primaryColor,
        unselectedItemColor: ThemeColors.textSecondary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: ThemeColors.inputFieldBackground,
        labelStyle: const TextStyle(
          color: ThemeColors.textPrimary,
        ),
        secondaryLabelStyle: const TextStyle(
          color: ThemeColors.textPrimary,
        ),
        selectedColor: ThemeColors.primaryColor,
        secondarySelectedColor: ThemeColors.primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        shape: StadiumBorder(),
        side: BorderSide.none,
        showCheckmark: false
      ),
    );
  }
}
