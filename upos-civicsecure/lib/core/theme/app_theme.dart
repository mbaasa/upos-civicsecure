import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color navyDark = Color(0xFF0D1B3E);
  static const Color navyMid = Color(0xFF1A2F5E);
  static const Color navyLight = Color(0xFF2A4A8A);
  static const Color gold = Color(0xFFFCBA12);
  static const Color goldLight = Color(0xFFFFD54F);
  static const Color ugandaRed = Color(0xFFBF0000);
  static const Color ugandaBlack = Color(0xFF1A1A1A);

  static const Color glassWhite = Color(0x22FFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);

  static const Color cardRed = Color(0xFFCC0000);
  static const Color cardGrey = Color(0xFF3A4A5C);
  static const Color cardRedLight = Color(0xFFD32F2F);
  static const Color cardGreen = Color(0xFF1B5E20);
  static const Color cardNavy = Color(0xFF1A2F5E);
  static const Color cardOrange = Color(0xFFE65100);

  static const Color success = Color(0xFF1B5E20);
  static const Color warning = Color(0xFFFCBA12);
  static const Color danger = Color(0xFFCC0000);
  static const Color emergency = Color(0xFFBF0000);

  static const Color background = Color(0xFFF0F3F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVar = Color(0xFFE8EDF5);

  static const Color textPrimary = Color(0xFF0D1B3E);
  static const Color textSecondary = Color(0xFF4A5568);
  static const Color textMuted = Color(0xFF8A94A6);

  static const Color divider = Color(0xFFDDE1EA);
  static const Color cardShadow = Color(0x220D1B3E);

  static const Color statusSubmitted = Color(0xFF6366F1);
  static const Color statusUnderReview = Color(0xFFFCBA12);
  static const Color statusAssigned = Color(0xFF2A4A8A);
  static const Color statusInvestigating = Color(0xFF7C3AED);
  static const Color statusResolved = Color(0xFF1B5E20);
  static const Color statusClosed = Color(0xFF6B7280);

  static const LinearGradient navyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D1B3E), Color(0xFF1A2F5E), Color(0xFF0D1B3E)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD54F), Color(0xFFFCBA12), Color(0xFFE6A800)],
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.navyDark,
        brightness: Brightness.light,
        primary: AppColors.navyDark,
        secondary: AppColors.gold,
        surface: AppColors.surface,
        background: AppColors.background,
      ),
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: GoogleFonts.inter().fontFamily,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w900,
          color: AppColors.textPrimary,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 15,
          color: AppColors.textPrimary,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.navyDark,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.navyDark,
          foregroundColor: Colors.white,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceVar,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.navyDark, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
      ),
      cardTheme: CardTheme(
        color: AppColors.surface,
        elevation: 4,
        shadowColor: AppColors.cardShadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final Color? color;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.18),
            Colors.white.withOpacity(0.06),
          ],
        ),
      ),
      child: child,
    );
  }
}

class UgandaStripe extends StatelessWidget {
  final double height;

  const UgandaStripe({super.key, this.height = 5});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: height, color: AppColors.ugandaBlack)),
        Expanded(child: Container(height: height, color: AppColors.gold)),
        Expanded(child: Container(height: height, color: AppColors.ugandaRed)),
        Expanded(child: Container(height: height, color: AppColors.ugandaBlack)),
        Expanded(child: Container(height: height, color: AppColors.gold)),
        Expanded(child: Container(height: height, color: AppColors.ugandaRed)),
      ],
    );
  }
}

class NavyHeaderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final navyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF0D1B3E), Color(0xFF1A2F5E)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      navyPaint,
    );

    final goldPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFCBA12), Color(0xFFFFD54F)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final goldPath = Path()
      ..moveTo(size.width * 0.45, size.height)
      ..quadraticBezierTo(
        size.width * 0.7,
        size.height * 0.3,
        size.width * 1.1,
        size.height * 0.1,
      )
      ..lineTo(size.width * 1.1, size.height * 0.22)
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.42,
        size.width * 0.5,
        size.height,
      )
      ..close();
    canvas.drawPath(goldPath, goldPaint);

    final redPaint = Paint()
      ..color = const Color(0xFFBF0000)
      ..style = PaintingStyle.fill;

    final redPath = Path()
      ..moveTo(size.width * 0.52, size.height)
      ..quadraticBezierTo(
        size.width * 0.76,
        size.height * 0.45,
        size.width * 1.1,
        size.height * 0.24,
      )
      ..lineTo(size.width * 1.1, size.height * 0.36)
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.58,
        size.width * 0.58,
        size.height,
      )
      ..close();
    canvas.drawPath(redPath, redPaint);

    final shinePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withOpacity(0.12),
          Colors.white.withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height * 0.5));
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * 0.5),
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
