import 'dart:ui';

const primary = Color(0xFF262221);
const secondary = Color(0xFFE57A78);
const accent = Color(0xFF313131);
const darkblue = Color(0xFF10141F);
const gray = Color(0xFF7E7F84);
const yellow = Color(0xFFF8D862);
const bluelight = Color(0xFF608DF9);
const white = Color(0xFFFFFFFF);
const whiteBackground = Color(0xFFEEF0F8);
const green = Color(0xFF1D9E75);
const purple = Color(0xFF7F77DD);

class AppColors {
  // Colores que NO cambian entre temas
  static const secondary = Color(0xFFE57A78);
  static const yellow = Color(0xFFF8D862);
  static const bluelight = Color(0xFF608DF9);
  static const green = Color(0xFF1D9E75);
  static const purple = Color(0xFF7F77DD);
  static const gray = Color(0xFF7E7F84);

  // Colores que SÍ cambian según tema
  static const darkBackground = Color(0xFF10141F); // tu darkblue
  static const darkSurface = Color(0xFF262221); // tu primary
  static const darkAccent = Color(0xFF313131); // tu accent
  static const darkText = Color(0xFFFFFFFF); // tu white

  static const lightBackground = Color(0xFFEEF0F8); // tu whiteBackground
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightAccent = Color(0xFFE8EAF0);
  static const lightText = Color(0xFF10141F);
}
