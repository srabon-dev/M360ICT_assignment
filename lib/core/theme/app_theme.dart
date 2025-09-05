import 'package:m360ict_task/app_export.dart';

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.bgColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.bgColor,
    elevation: 0,
    iconTheme: IconThemeData(color: AppColors.textTitle),
    titleTextStyle: TextStyle(
      color: AppColors.textTitle,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
  colorScheme: ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.accent,
  ),
  navigationBarTheme: NavigationBarThemeData(
    indicatorColor: AppColors.lightBlue,
    surfaceTintColor: AppColors.lightBlue,
    iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: AppColors.primary);
        }
        return IconThemeData(color: AppColors.black);
      },
    ),
  ),
  cardTheme: const CardTheme(
    color: AppColors.cardBg,
    elevation: 0,
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
  ),
  textTheme: const TextTheme(
    titleSmall: TextStyle(color: AppColors.textTitle),
    bodySmall: TextStyle(color: AppColors.textDescription),
  ),
);
