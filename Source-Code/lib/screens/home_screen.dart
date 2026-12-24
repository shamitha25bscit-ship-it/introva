import 'package:introva/services/app_info_service.dart';
import 'package:introva/widgets/app_header_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _infoService = AppInfoService();

  @override
  Widget build(BuildContext context) {
    final info = _infoService.getAppInfo();

    return Scaffold(
      appBar: AppBar(title: Text(info.name)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppHeaderCard(info: info),
            ],
          ),
        ),
      ),
    );
  }
}
