import 'package:material_ui/material_ui.dart';

import 'screens/discovery_screen.dart';
import 'screens/papers_screen.dart';
import 'screens/archive_screen.dart';
import 'utils/app_theme.dart';

import 'package:hive_ce_flutter/hive_flutter.dart';

import 'hive/hive_registrar.g.dart';
import 'models/paper.dart';
import 'models/record.dart';
import 'repos/paper_repo.dart';
import 'repos/research_repo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapters();

  await Hive.openBox<Paper>('papersBox');
  await Hive.openBox<Record>('recordsBox');

  runApp(const PaperoniApp());
}

class PaperoniApp extends StatelessWidget {
  const PaperoniApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Paperoni',
      debugShowCheckedModeBanner: false,
      theme: PaperoniTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key}); //note homepage required a title asw but here only key because title is described later

  @override
  State<HomeScreen> createState() => _HomeScreenState(); //createState() returns _HomeScreenState  even if State<HomeScreen> is also its superclass
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  //repo instances
  final PaperRepository paperRepository = PaperRepository();
  final ResearchRepository researchRepository = ResearchRepository();

  late final List<Widget> _screens = [ ///this is no longer const
    DiscoveryScreen(paperRepository: paperRepository,
    researchRepository: researchRepository), //Dependency Injection
    PapersScreen(
      paperRepository: paperRepository,
      researchRepository: researchRepository,
    ),
    ArchiveScreen(
      paperRepository: paperRepository,
      researchRepository: researchRepository,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paperoni'), centerTitle: true),

      body: _screens[_selectedIndex],

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discovery',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            selectedIcon: Icon(Icons.library_books),
            label: 'Papers',
          ),
          NavigationDestination(
            icon: Icon(Icons.archive_outlined),
            selectedIcon: Icon(Icons.archive),
            label: 'Archive',
          ),
        ],
      ),
    );
  }
}
