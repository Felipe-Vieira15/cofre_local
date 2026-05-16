import 'package:shared_preferences/shared_preferences.dart';

class MigrationService {
  static const _dbVersionKey = 'data_version';
  static const int _currentVersion = 2;

  static Future<void> checkAndRunMigration() async {
    final prefs = await SharedPreferences.getInstance();
    int oldVersion = prefs.getInt(_dbVersionKey) ?? 1;

    if (oldVersion < _currentVersion) {
      if (oldVersion == 1) {
        final oldUserPref = prefs.getString('user_name_old');
        if (oldUserPref != null) {
          await prefs.setString('user_name', oldUserPref);
          await prefs.remove('user_name_old');
        }
      }
      
      await prefs.setInt(_dbVersionKey, _currentVersion);
    }
  }
}