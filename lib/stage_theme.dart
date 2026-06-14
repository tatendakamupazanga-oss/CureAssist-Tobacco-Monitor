import 'package:flutter/material.dart';

Color getStageColor(String stage) {
  switch (stage.toLowerCase()) {

    case "testing":
      return const Color(0xFF2196F3); // Blue

    case "yellowing":
      return const Color(0xFFE6C229); // Tobacco Yellow

    case "fixing":
      return const Color(0xFFD97706); // Orange

    case "drying":
      return const Color(0xFF8B5E3C); // Tobacco Brown

    default:
      return const Color(0xFF2E7D32); // Green
  }
}