import 'package:introva/models/app_info.dart';

class AppInfoService {
  const AppInfoService();

  AppInfo getAppInfo() {
    return const AppInfo(
      name: 'Introva',
      tagline: 'Clean starter architecture ready for feature development.',
      version: '1.0.0',
    );
  }
}
