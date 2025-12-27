import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
// 引入頁面
import 'pages/jurassic.dart';
import 'pages/cretaceous.dart';
import 'pages/not_dino.dart';

void main() {
  runApp(const DinosaurApp());
}

class DinosaurApp extends StatelessWidget {
  const DinosaurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dinosaur App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // 設定全域背景色
        scaffoldBackgroundColor: Colors.blue.shade900,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onTappedItem(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // 這裡對應到底部導覽列的三個頁面
  final List<Widget> _pages = const [
    JurassicPage(),
    CretaceousPage(),
    NotDinoPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldLeave = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('你要離開恐龍世界嗎?'),
            actions: <Widget>[
              TextButton(
                child: const Text("留下來"),
                onPressed: () => Navigator.pop(context, false),
              ),
              TextButton(
                child: const Text("離開"),
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
        );
        if (shouldLeave == true) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('恐龍百科'),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            // 顯示目前選中的頁面
            child: _pages[_selectedIndex],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.blue.shade900,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white38,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          iconSize: 30,
          currentIndex: _selectedIndex,
          onTap: _onTappedItem,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                  'assets/svg/1.svg',
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  width: 50.0,
                  height: 50.0,
              ),
              label: '侏儸紀'
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/svg/tri.svg',
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                width: 50.0,
                height: 50.0,
              ),
              label: '白堊紀',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/svg/3.svg',
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                width: 50.0,
                height: 50.0,
              ),
              label: '非恐龍',
            ),
          ],
        ),
      ),
    );
  }
}