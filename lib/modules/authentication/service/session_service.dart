import 'dart:typed_data';

import 'package:encrypt/encrypt.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/auth_model.dart';

class SessionService extends GetxService {
  AppUser user = AppUser();
  String userId = '';
  bool isFirstVisit = false;

  final String _encKey = 'uq7Gf9L2bR4kV1sT8zN6xY0pH3mC5QaZ'; // 32 chars

  Future<void> getSessionInfo() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString("userId") ?? '';

    if (stored.isEmpty) {
      userId = '';
      return;
    }
    try {
      final bytes = Encrypted.fromBase64(stored).bytes;
      final iv = IV(bytes.sublist(0, 16)); // first 16 bytes
      final cipherText = Encrypted(bytes.sublist(16)); // rest is ciphertext
      final encrypter = Encrypter(AES(Key.fromUtf8(_encKey)));
      userId = encrypter.decrypt(cipherText, iv: iv);
    } catch (e) {
      print('Decryption failed: $e');
      userId = '';
      await prefs.remove("userId");
    }
  }

  Future<void> createSession() async {
    if (userId.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final encrypter = Encrypter(AES(Key.fromUtf8(_encKey)));
    final iv = IV.fromSecureRandom(16); // random IV
    final encrypted = encrypter.encrypt(userId, iv: iv);
    final combined = [...iv.bytes, ...encrypted.bytes];
    await prefs.setString("userId", Encrypted(Uint8List.fromList(combined)).base64);
  }
  Future<void> removeSession() async {
    final prefs = await SharedPreferences.getInstance();
    userId = '';
    await prefs.remove("userId");
  }
}
