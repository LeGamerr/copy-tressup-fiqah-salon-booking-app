// Compares each old withOpacity() colour in bookingpage.dart with its withValues() replacement.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const brown = Color(0xFF6D4C41);
  final cases = <(int, Color, double)>[
    (352, brown, 0.3),
    (417, Colors.black, 0.03),
    (448, Colors.white, 0.2),
    (449, brown, 0.1),
    (533, Colors.black, 0.03),
    (545, brown, 0.1),
    (685, brown, 0.3),
    (728, Colors.black, 0.08),
    (789, brown, 0.2),
    (853, brown, 0.4),
  ];
  for (final (line, color, opacity) in cases) {
    test('baseline line $line, opacity $opacity', () {
      final before = color.withOpacity(opacity);
      final after = color.withValues(alpha: opacity);
      // ignore: avoid_print
      print('L$line before ${before.toARGB32().toRadixString(16)} '
          'after ${after.toARGB32().toRadixString(16)} '
          'alpha diff ${(before.a - after.a).abs().toStringAsFixed(5)}');
      expect(after.toARGB32(), before.toARGB32());
    });
  }
}
