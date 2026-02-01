import 'package:hive/hive.dart';
import 'hive_init.dart';

class CacheService {

  static Future<void> saveToken(String token) async {
    final box = Hive.box(HiveInit.authBox);
    await box.put('token', token);
  }
  static String? getToken() {
    if (!Hive.isBoxOpen(HiveInit.authBox)) return null;
    final box = Hive.box(HiveInit.authBox);
    return box.get('token') as String?;
  }
  static Future<void> clearToken() async {
    final box = Hive.box(HiveInit.authBox);
    await box.delete('token');
  }
  static Future<void> saveProfile(Map<String, dynamic> json) async {
    final box = Hive.box(HiveInit.profileBox);
    await box.put('profile', json);
  }

  static Map<String, dynamic>? getProfile() {
    if (!Hive.isBoxOpen(HiveInit.profileBox)) return null;
    final box = Hive.box(HiveInit.profileBox);
    final data = box.get('profile');
    return data != null ? Map<String, dynamic>.from(data) : null;
  }

  static Future<void> clearProfile() async {
    final box = Hive.box(HiveInit.profileBox);
    await box.clear();
  }

  static Future<void> clearAll() async {
    await clearToken();
    await clearProfile();
  }
}
