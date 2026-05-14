import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_profile.dart';

class StorageService {
  static const _secureStorage = FlutterSecureStorage();
  
  static late Box<UserProfile> userBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    
    Hive.registerAdapter(UserProfileAdapter());
    
    userBox = await Hive.openBox<UserProfile>('userProfileBox');
  }

  static Future<void> saveToken(String token) async {
    await _secureStorage.write(key: 'authToken', value: token);
  }

  static Future<String?> getToken() async {
    return await _secureStorage.read(key: 'authToken');
  }

  static Future<void> deleteToken() async {
    await _secureStorage.delete(key: 'authToken');
  }
}