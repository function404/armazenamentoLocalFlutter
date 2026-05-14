import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import 'settings_service.dart';
import 'storage_service.dart';

class MigrationService {
  
  static Future<void> checkAndMigrateData() async {
    final prefs = await SharedPreferences.getInstance();
    
    int currentVersion = SettingsService.dataVersion;

    if (currentVersion == 1) {
      String? oldName = prefs.getString('old_user_name');
      String? oldEmail = prefs.getString('old_user_email');

      if (oldName != null && oldEmail != null) {
        final migratedProfile = UserProfile(
          nome: oldName,
          email: oldEmail,
          dataCadastro: DateTime.now(),
          pontuacao: prefs.getInt('old_user_score') ?? 0,
        );

        await StorageService.userBox.put('currentUser', migratedProfile);

        await prefs.remove('old_user_name');
        await prefs.remove('old_user_email');
        await prefs.remove('old_user_score');
      }

      await SettingsService.setDataVersion(2);
    }
  }
  
  static Future<void> injectV1DummyData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('old_user_name', 'Lincoln (Utilizador da V1)');
    await prefs.setString('old_user_email', 'lincoln.v1@teste.com');
    await prefs.setInt('old_user_score', 150);
    await SettingsService.setDataVersion(1);
  }
}