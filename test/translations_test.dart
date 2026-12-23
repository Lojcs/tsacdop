import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// An empty translation is used as is, only a missing one falls back to English.
/// Android rejects media controls with empty labels, so empty translations
/// prevent the playback notification and foreground service from starting.
void main() {
  final arbFiles = Directory('lib/l10n')
      .listSync()
      .whereType<File>()
      .where((file) => file.path.endsWith('.arb'));

  for (final file in arbFiles) {
    test('${file.uri.pathSegments.last} has no empty translations', () {
      final entries =
          jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final emptyKeys = entries.entries
          .where((e) => e.value is String && (e.value as String).trim().isEmpty)
          .map((e) => e.key);
      expect(emptyKeys, isEmpty);
    });
  }
}
