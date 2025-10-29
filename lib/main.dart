import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:purchase/providers/purchase_provider.dart';
import 'package:purchase/screens/add_purchase_screen.dart';
import 'package:purchase/screens/home_screen.dart';
import 'package:purchase/screens/stats_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PurchaseProvider()),
      ],
      child: MaterialApp(
        title: 'Учет расходов',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),home: MainScreen(),
        debugShowCheckedModeBanner:false ,
        // initialRoute: '/',
        // routes: {
        //   '/': (context) => HomeScreen(),
        //   '/add': (context) => AddPurchaseScreen(),
          // '/stats': (context) => StatsScreen(),
        //},
      ),
    );
  }
}
  class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
  }

  class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
  HomeScreen(),
StatsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    body: _screens[_currentIndex],
  bottomNavigationBar: BottomNavigationBar(
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  items: const [
  BottomNavigationBarItem(
  icon: Icon(Icons.home),
  label: 'Главная',
  ),
  BottomNavigationBarItem(
  icon: Icon(Icons.timeline),
  label: 'Статистика',
  ),
  ],
  ),
  );
  }
}