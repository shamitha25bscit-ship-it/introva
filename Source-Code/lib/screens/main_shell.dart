import 'package:introva/models/intro_topic.dart';
import 'package:introva/screens/home_screen.dart';
import 'package:introva/screens/practice_screen.dart';
import 'package:introva/screens/progress_screen.dart';
import 'package:introva/screens/topics_screen.dart';
import 'package:introva/services/progress_service.dart';
import 'package:introva/services/topic_service.dart';
import 'package:material_ui/material_ui.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.progressService});

  final ProgressService progressService;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  late final List<IntroTopic> _topics;

  @override
  void initState() {
    super.initState();
    _topics = const TopicService().getTopics();
  }

  void _setTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        topics: _topics,
        progressService: widget.progressService,
        onNavigateTab: _setTab,
      ),
      TopicsScreen(
        topics: _topics,
        progressService: widget.progressService,
      ),
      PracticeScreen(
        topics: _topics,
        progressService: widget.progressService,
      ),
      ProgressScreen(
        topics: _topics,
        progressService: widget.progressService,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _setTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Topics',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note_rounded),
            label: 'Practice',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}
