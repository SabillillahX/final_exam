import 'package:flutter/material.dart';

class ResponsiveConstants {
  static late double screenWidth;
  static late double screenHeight;
  static late double blockWidth;
  static late double blockHeight;

  static void init(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    screenWidth = mediaQueryData.size.width;
    screenHeight = mediaQueryData.size.height;
    
    final scalingFactor = _getScalingFactor();
    blockWidth = (screenWidth / 100) * scalingFactor;
    blockHeight = (screenHeight / 100) * scalingFactor;
  }

  static double _getScalingFactor() {
    if (isDesktop) return 0.6;
    if (isTablet) return 0.60;
    if (isSmallMobile) return 1.2;
    return 1.0;
  }

  // ===== FONT SIZES =====
  /// Font size kecil (relatif terhadap lebar layar)
  static double get fontSmall => blockWidth * 3; // ~3% dari lebar layar

  static double get fontSemiMedium => blockWidth * 3.2; // ~3% dari lebar layar

  /// Font size medium (relatif terhadap lebar layar)
  static double get fontMedium => blockWidth * 3.5; // ~4% dari lebar layar
  
  /// Font size besar (relatif terhadap lebar layar)
  static double get fontLarge => blockWidth * 4.5; // ~5% dari lebar layar
  
  /// Font size extra besar (relatif terhadap lebar layar)
  static double get fontExtraLarge => blockWidth * 5.5; // ~6% dari lebar layar

  // ===== PADDING & MARGIN =====
  /// Padding/margin kecil (relatif terhadap lebar layar)
  static double get paddingSmall => blockWidth * 1.5; // ~2% dari lebar layar
  
  /// Padding/margin medium (relatif terhadap lebar layar)
  static double get paddingMedium => blockWidth * 4.0; // ~4% dari lebar layar
  
  /// Padding/margin besar (relatif terhadap lebar layar)
  static double get paddingLarge => blockWidth * 6.0; // ~6% dari lebar layar

  // ===== MARGIN SIZES =====
  /// Margin sangat kecil (relatif terhadap lebar layar)
  static double get marginXSmall => blockWidth * 0.5; // ~0.5% dari lebar layar
  
  /// Margin kecil (relatif terhadap lebar layar)
  static double get marginSmall => blockWidth * 1.0; // ~1% dari lebar layar
  
  /// Margin medium (relatif terhadap lebar layar)
  static double get marginMedium => blockWidth * 2.0; // ~2% dari lebar layar
  
  /// Margin besar (relatif terhadap lebar layar)
  static double get marginLarge => blockWidth * 3.0; // ~3% dari lebar layar
  
  /// Margin sangat besar (relatif terhadap lebar layar)
  static double get marginXLarge => blockWidth * 4.0; // ~4% dari lebar layar

  // ===== BUTTON DIMENSIONS =====
  /// Tinggi button standar (relatif terhadap tinggi layar)
  /// Dioptimalkan untuk tablet agar tidak terlalu tinggi
  static double get buttonHeight {
    if (isTablet) return blockHeight * 6.0; // Lebih pendek di tablet
    return blockHeight * 6.0; // Standar untuk mobile
  }
  
  /// Lebar button standar (relatif terhadap lebar layar)
  static double get buttonWidth => blockWidth * 80.0;

  // ===== BORDER RADIUS =====
  /// Border radius standar (relatif terhadap lebar layar)
  static double get borderRadius => blockWidth * 2.0; // ~2% dari lebar layar

  // ===== TEXT STYLES =====
  /// Text style untuk heading/judul
  /// Font besar, bold, warna hitam
  static TextStyle get heading => TextStyle(
    fontSize: fontLarge,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  /// Text style untuk body text
  /// Font medium, weight normal, warna hitam agak abu
  static TextStyle get body => TextStyle(
    fontSize: fontMedium,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
  );

  /// Text style untuk text kecil
  /// Font kecil, warna abu-abu
  static TextStyle get small => TextStyle(
    fontSize: fontSmall,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );

  /// Text style untuk button text
  /// Font medium, semi-bold, warna putih
  static TextStyle get button => TextStyle(
    fontSize: fontMedium,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // ===== HELPER METHODS =====
  /// Mendapatkan persentase dari lebar layar
  /// 
  /// [percentage] - persentase yang diinginkan (1-100)
  /// Returns: double value dalam pixels
  static double widthPercentage(double percentage) {
    return blockWidth * percentage;
  }

  /// Mendapatkan persentase dari tinggi layar
  /// 
  /// [percentage] - persentase yang diinginkan (1-100)
  /// Returns: double value dalam pixels
  static double heightPercentage(double percentage) {
    return blockHeight * percentage;
  }

  /// Mendapatkan ukuran font berdasarkan persentase lebar layar
  /// 
  /// [percentage] - persentase yang diinginkan (1-10 biasanya)
  /// Returns: double value untuk font size
  static double fontSizePercentage(double percentage) {
    return blockWidth * percentage;
  }

  // ===== RESPONSIVE BREAKPOINTS =====
  /// Mengecek apakah device adalah mobile kecil
  static bool get isSmallMobile => screenWidth < 350;
  
  /// Mengecek apakah device adalah mobile
  static bool get isMobile => screenWidth < 768;
  
  /// Mengecek apakah device adalah tablet
  static bool get isTablet => screenWidth >= 768 && screenWidth < 1024;
  
  /// Mengecek apakah device adalah desktop
  static bool get isDesktop => screenWidth >= 1024;

  // ===== ADDITIONAL USEFUL CONSTANTS =====
  /// Icon very small size
  static double get iconVerySmall => blockWidth * 2.5;

  /// Icon size kecil
  static double get iconSmall => blockWidth * 3.5;
  
  /// Icon size medium
  static double get iconMedium => blockWidth * 6.0;
  
  /// Icon size besar
  static double get iconLarge => blockWidth * 8.0;

  /// Card elevation standar
  static double get cardElevation => 4.0;

  /// App bar height responsif
  /// Dioptimalkan untuk tablet agar tidak terlalu tinggi
  static double get appBarHeight {
    if (isTablet) return blockHeight * 7.0; // Lebih pendek di tablet
    return blockHeight * 8.0; // Standar untuk mobile
  }

  /// Bottom navigation height responsif
  /// Dioptimalkan untuk tablet agar tidak terlalu tinggi
  static double get bottomNavHeight {
    if (isTablet) return blockHeight * 8.0; // Lebih pendek di tablet
    return blockHeight * 10.0; // Standar untuk mobile
  }

  // ===== EDGE INSETS HELPERS =====
  /// EdgeInsets untuk padding kecil semua sisi
  static EdgeInsets get paddingAllSmall => EdgeInsets.all(paddingSmall);
  
  /// EdgeInsets untuk padding medium semua sisi
  static EdgeInsets get paddingAllMedium => EdgeInsets.all(paddingMedium);
  
  /// EdgeInsets untuk padding besar semua sisi
  static EdgeInsets get paddingAllLarge => EdgeInsets.all(paddingLarge);

  /// EdgeInsets untuk padding horizontal kecil
  static EdgeInsets get paddingHorizontalSmall => EdgeInsets.symmetric(horizontal: paddingSmall);
  
  /// EdgeInsets untuk padding horizontal medium
  static EdgeInsets get paddingHorizontalMedium => EdgeInsets.symmetric(horizontal: paddingMedium);
  
  /// EdgeInsets untuk padding horizontal besar
  static EdgeInsets get paddingHorizontalLarge => EdgeInsets.symmetric(horizontal: paddingLarge);

  /// EdgeInsets untuk padding vertikal kecil
  static EdgeInsets get paddingVerticalSmall => EdgeInsets.symmetric(vertical: paddingSmall);
  
  /// EdgeInsets untuk padding vertikal medium
  static EdgeInsets get paddingVerticalMedium => EdgeInsets.symmetric(vertical: paddingMedium);
  
  /// EdgeInsets untuk padding vertikal besar
  static EdgeInsets get paddingVerticalLarge => EdgeInsets.symmetric(vertical: paddingLarge);

  // ===== MARGIN EDGE INSETS HELPERS =====
  /// EdgeInsets untuk margin sangat kecil semua sisi
  static EdgeInsets get marginAllXSmall => EdgeInsets.all(marginXSmall);
  
  /// EdgeInsets untuk margin kecil semua sisi
  static EdgeInsets get marginAllSmall => EdgeInsets.all(marginSmall);
  
  /// EdgeInsets untuk margin medium semua sisi
  static EdgeInsets get marginAllMedium => EdgeInsets.all(marginMedium);
  
  /// EdgeInsets untuk margin besar semua sisi
  static EdgeInsets get marginAllLarge => EdgeInsets.all(marginLarge);
  
  /// EdgeInsets untuk margin sangat besar semua sisi
  static EdgeInsets get marginAllXLarge => EdgeInsets.all(marginXLarge);

  /// EdgeInsets untuk margin horizontal kecil
  static EdgeInsets get marginHorizontalSmall => EdgeInsets.symmetric(horizontal: marginSmall);
  
  /// EdgeInsets untuk margin horizontal medium
  static EdgeInsets get marginHorizontalMedium => EdgeInsets.symmetric(horizontal: marginMedium);
  
  /// EdgeInsets untuk margin horizontal besar
  static EdgeInsets get marginHorizontalLarge => EdgeInsets.symmetric(horizontal: marginLarge);

  /// EdgeInsets untuk margin vertikal kecil
  static EdgeInsets get marginVerticalSmall => EdgeInsets.symmetric(vertical: marginSmall);
  
  /// EdgeInsets untuk margin vertikal medium
  static EdgeInsets get marginVerticalMedium => EdgeInsets.symmetric(vertical: marginMedium);
  
  /// EdgeInsets untuk margin vertikal besar
  static EdgeInsets get marginVerticalLarge => EdgeInsets.symmetric(vertical: marginLarge);

  // ===== TABLET OPTIMIZATION METHODS =====
  /// Font size yang dioptimalkan untuk tablet
  static double get tabletOptimizedFontSmall => isTablet ? fontSmall * 0.9 : fontSmall;
  static double get tabletOptimizedFontMedium => isTablet ? fontMedium * 0.9 : fontMedium;
  static double get tabletOptimizedFontLarge => isTablet ? fontLarge * 0.9 : fontLarge;
  
  /// Icon size yang dioptimalkan untuk tablet
  static double get tabletOptimizedIconSmall => isTablet ? iconSmall * 0.9 : iconSmall;
  static double get tabletOptimizedIconMedium => isTablet ? iconMedium * 0.9 : iconMedium;
  static double get tabletOptimizedIconLarge => isTablet ? iconLarge * 0.9 : iconLarge;
  
  /// Padding yang dioptimalkan untuk tablet
  static double get tabletOptimizedPaddingSmall => isTablet ? paddingSmall * 0.8 : paddingSmall;
  static double get tabletOptimizedPaddingMedium => isTablet ? paddingMedium * 0.8 : paddingMedium;
  static double get tabletOptimizedPaddingLarge => isTablet ? paddingLarge * 0.8 : paddingLarge;
  
  /// Margin yang dioptimalkan untuk tablet
  static double get tabletOptimizedMarginSmall => isTablet ? marginSmall * 0.8 : marginSmall;
  static double get tabletOptimizedMarginMedium => isTablet ? marginMedium * 0.8 : marginMedium;
  static double get tabletOptimizedMarginLarge => isTablet ? marginLarge * 0.8 : marginLarge;
}