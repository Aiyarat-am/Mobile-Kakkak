import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// =======================
/// 🎨 COLORS (Leather Theme)
/// =======================

/// สีหลัก (น้ำตาลเข้ม หนัง)
Color primaryColor = const Color(0xFF5A3E2B);

/// สีรอง (ขาวนวล)
Color secondaryColor = const Color(0xFFFFFFFF);

/// พื้นหลัง (น้ำตาลอ่อน นุ่ม)
Color backgroundColor = const Color(0xFFF7F7F7);

/// พื้นหลังหลักของแอป (ให้โทนเดียวกับหน้า Home)
const Color appBackgroundColor = Color(0xFFF7F7F7);

/// พื้นหลัง Gradient - สีฟ้าแบบไล่เฉด (อ่อนกว่า)
const LinearGradient blueGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFF4E7EA2),
    Color(0xFF2C5364),
  ],
);

/// พื้นหลัง Gradient - โทนเข้มของหน้า Home (ใช้เป็นพื้นหลังหลักของแอป)
const LinearGradient darkGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFF7F7F7),
    Color(0xFFEAF0F4),
  ],
);

/// การ์ด / กล่อง
Color cardColor = const Color(0xFFFFFFFF);

/// ตัวอักษร
Color textColor = const Color(0xFF2E2E2E);
Color subTextColor = const Color(0xFF7A6A5F);

/// เส้นขอบ
Color borderColor = const Color(0xFFE0D4C8);

/// สีอันตราย
Color dangerColor = const Color(0xFFB00020);

/// =======================
/// ✍️ TEXT STYLES
/// =======================

TextStyle headerStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 24,
  fontWeight: FontWeight.w600,
  color: textColor,
);

TextStyle bodyStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 16,
  color: textColor,
);

TextStyle subBodyStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 14,
  color: subTextColor,
);

TextStyle menuStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: textColor,
);

TextStyle dangerStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: dangerColor,
);
