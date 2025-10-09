import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:hive/hive.dart';
import '../models/user.dart';

class AuthService {
  final Box<User> _userBox = Hive.box<User>('users');

  String _hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final user = _userBox.values.firstWhere(
        (user) => user.email == email,
        orElse: () => User(email: '', passwordHash: ''),
      );

      if (user.email.isEmpty) {
        return {'success': false, 'message': 'User not found'};
      }

      if (user.passwordHash == _hashPassword(password)) {
        return {'success': true, 'message': 'Login successful'};
      } else {
        return {'success': false, 'message': 'Invalid password'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  Future<Map<String, dynamic>> signup(String email, String password) async {
    try {
      if (_userBox.values.any((user) => user.email == email)) {
        return {'success': false, 'message': 'Email already exists'};
      }

      final passwordHash = _hashPassword(password);
      await _userBox.add(User(email: email, passwordHash: passwordHash));
      return {'success': true, 'message': 'Registration successful'};
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }
}