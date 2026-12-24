import 'package:introva/screens/splash_screen.dart';
import 'package:introva/services/progress_service.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final progressService = ProgressService();
  await progressService.load();
  runApp(IntrovaApp(progressService: progressService));
}

class IntrovaApp extends StatelessWidget {
  const IntrovaApp({super.key, this.progressService});

  final ProgressService? progressService;

  @override
  Widget build(BuildContext context) {
    final service = progressService ?? ProgressService(persist: false);

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        return MaterialApp(
          title: 'Introva',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF4F46E5),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          themeMode: service.themeMode,
          home: SplashScreen(progressService: service),
        );
      },
    );
  }
}
