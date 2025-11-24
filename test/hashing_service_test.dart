import 'package:flutter_test/flutter_test.dart';
import 'package:phone_number/app/services/hashing_service.dart';

void main() {
  group('HashingService', () {
    test('normalizeNumber removes non-digits', () {
      expect(
        HashingService.normalizeNumber('+966-50-123-4567'),
        '966501234567',
      );
      expect(HashingService.normalizeNumber('0501234567'), '0501234567');
      expect(HashingService.normalizeNumber('(050) 123 4567'), '0501234567');
    });

    test('normalizeNumber handles 00 prefix', () {
      // The current implementation replaces 00 with + then strips non-digits.
      // Let's verify the logic in HashingService.dart:
      // if (cleaned.startsWith('00')) cleaned = '+${cleaned.substring(2)}';
      // return cleaned.replaceAll(RegExp(r'\D'), '');
      // So '00966' -> '+966' -> '966' (because + is stripped by \D)

      expect(HashingService.normalizeNumber('00966501234567'), '966501234567');
    });

    test('hashNumber returns consistent SHA-256 hash', () {
      final phone = '+966501234567';
      final hash1 = HashingService.hashNumber(phone);
      final hash2 = HashingService.hashNumber(phone);

      expect(hash1, hash2);
      expect(hash1.length, 64); // SHA-256 hex string length
    });

    test('hashNumber is different for different numbers', () {
      final hash1 = HashingService.hashNumber('123456');
      final hash2 = HashingService.hashNumber('123457');

      expect(hash1, isNot(equals(hash2)));
    });
  });
}
