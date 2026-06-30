import 'package:uuid/uuid.dart';
import '../../core/constants/storage_keys.dart';
import '../../core/utils/exceptions.dart';
import '../datasources/local_storage_service.dart';
import '../datasources/secure_storage_service.dart';
import '../models/user_model.dart';

class AuthRepository {
  final LocalStorageService localStorageService;
  final SecureStorageService secureStorageService;
  final Uuid _uuid = const Uuid();

  AuthRepository({
    required this.localStorageService,
    required this.secureStorageService,
  });

  Future<UserModel> login(String email, String password) async {
    try {
      // Get stored credentials
      final storedEmail = localStorageService.getString(StorageKeys.userEmail);
      final storedPassword = await secureStorageService.read(StorageKeys.userPassword);

      if (storedEmail == null || storedPassword == null) {
        throw AuthException('No account found. Please sign up first.');
      }

      if (email != storedEmail || password != storedPassword) {
        throw AuthException('Invalid email or password');
      }

      // Get user data
      final userId = localStorageService.getString(StorageKeys.userId) ?? '';
      final userName = localStorageService.getString(StorageKeys.userName) ?? '';

      final user = UserModel(
        id: userId,
        email: email,
        name: userName,
        createdAt: DateTime.now(),
      );

      await localStorageService.setBool(StorageKeys.isLoggedIn, true);

      return user;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Login failed: $e');
    }
  }

  Future<UserModel> signup(String email, String name, String password) async {
    try {
      // Check if user already exists
      final existingEmail = localStorageService.getString(StorageKeys.userEmail);
      if (existingEmail != null) {
        throw AuthException('An account already exists. Please login instead.');
      }

      final userId = _uuid.v4();
      final user = UserModel(
        id: userId,
        email: email,
        name: name,
        createdAt: DateTime.now(),
      );

      // Store user data
      await localStorageService.setString(StorageKeys.userId, userId);
      await localStorageService.setString(StorageKeys.userEmail, email);
      await localStorageService.setString(StorageKeys.userName, name);
      await secureStorageService.write(StorageKeys.userPassword, password);
      await localStorageService.setBool(StorageKeys.isLoggedIn, true);

      return user;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Signup failed: $e');
    }
  }

  Future<void> logout() async {
    try {
      await localStorageService.setBool(StorageKeys.isLoggedIn, false);
    } catch (e) {
      throw AuthException('Logout failed: $e');
    }
  }

  Future<bool> isLoggedIn() async {
    try {
      return localStorageService.getBool(StorageKeys.isLoggedIn) ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final isLoggedIn = await this.isLoggedIn();
      if (!isLoggedIn) return null;

      final userId = localStorageService.getString(StorageKeys.userId);
      final userEmail = localStorageService.getString(StorageKeys.userEmail);
      final userName = localStorageService.getString(StorageKeys.userName);

      if (userId == null || userEmail == null || userName == null) {
        return null;
      }

      return UserModel(
        id: userId,
        email: userEmail,
        name: userName,
        createdAt: DateTime.now(),
      );
    } catch (e) {
      return null;
    }
  }
}