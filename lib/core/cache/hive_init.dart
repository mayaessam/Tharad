import 'package:hive_flutter/hive_flutter.dart';

class HiveInit {
  static const String authBox = 'authBox';
  static const String profileBox = 'profileBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(authBox);
    await Hive.openBox(profileBox);
  }
}
