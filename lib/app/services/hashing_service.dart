import 'dart:convert';
import 'package:crypto/crypto.dart';

class HashingService {
  /// Normalizes a phone number to E.164 format or a clean standard format.
  /// Removes all non-digit characters.
  /// If the number starts with '00', it replaces it with '+'.
  /// If the number starts with '0', it assumes it's a local number (this logic might need adjustment based on specific country rules,
  /// but for a general purpose app, we'll keep it simple or assume the user provides international codes if needed,
  /// or we can just strip non-digits).
  ///
  /// For this specific requirement, we will remove all non-digits.
  /// Normalizes a phone number.
  /// 1. Removes all non-digits.
  /// 2. Removes leading zeros.
  /// Normalizes a phone number.
  /// 1. Removes all non-digits.
  /// 2. Removes leading zeros.
  static String normalizeNumber(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'\D'), '');
    // Remove leading zeros
    return cleaned.replaceFirst(RegExp(r'^0+'), '');
  }

  /// Generates a SHA-256 hash of the normalized phone number.
  static String hashNumber(String phone) {
    final normalized = normalizeNumber(phone);
    final bytes = utf8.encode(normalized);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Returns the search key (Local Number without Country Code).
  static String extractSearchKey(String phone) {
    String normalized = normalizeNumber(phone);
    return stripCountryCode(normalized);
  }

  /// Strips known country codes from the start of the number.
  static String stripCountryCode(String normalized) {
    // List of country codes to strip (Only Yemen and Saudi Arabia as requested)
    final countryCodes = [
      '967', // Yemen
      '966', // Saudi Arabia
    ];

    for (var code in countryCodes) {
      if (normalized.startsWith(code) && normalized.length > code.length) {
        return normalized.substring(code.length);
      }
    }
    return normalized;
  }
}
