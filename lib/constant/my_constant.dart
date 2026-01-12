import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Color primaryColor = Color.fromARGB(255, 0, 0, 0);
Color secondaryColor = Color.fromARGB(255, 255, 255, 255);

Color lightBackgroundColor = Color.fromARGB(255, 233, 230, 230);
Color darkBackgroundColor = Color.fromARGB(255, 109, 108, 108);
Color backgroundColor = Color.fromARGB(255, 204, 255, 252);
Color textColor = Color.fromARGB(255, 0, 0, 0);

TextStyle headerStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 24,
  color: primaryColor,
);

TextStyle bodyStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 16,
  color: textColor,
);

TextStyle dangerStyle = TextStyle(
  fontFamily: GoogleFonts.ubuntu().fontFamily,
  fontSize: 16,
  color: Colors.red,
);