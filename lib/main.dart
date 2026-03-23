import 'package:flutter/material.dart';
// Asegúrate de que estas rutas sean correctas en tu proyecto
import 'pages/page1.dart';
import 'pages/page2.dart';
import 'pages/page3.dart';
import 'pages/page4.dart';
import 'pages/page5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crunchyroll Clone',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFFF6600),
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF111111),
          elevation: 0,
        ),
        // Se eliminó TabBarTheme para evitar errores de compatibilidad
      ),
      home: const MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      vsync: this,
      length: 5,
      initialIndex: 0,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFF1A1A1A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF111111),
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              // Corrección de ClipRRect
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://raw.githubusercontent.com/MunizSalinasVictor/Imagenes-para-flutter-6toI-11-feb-2026/refs/heads/main/toppng.com-black-and-white-crunchyroll-logo-1000x1000.png',
                  width: 20,
                  height: 20,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Crunchyroll',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search_rounded, color: Color(0xFFCCCCCC), size: 22),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFFCCCCCC), size: 22),
              onPressed: () {},
            ),
          ],
          centerTitle: false,
          elevation: 0,
        ),
        body: Column(
          children: [
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  Page1(),
                  Page2(),
                  Page3(),
                  Page4(),
                  Page5(),
                ],
              ),
            ),
            // Implementación del Punto 2: Estilos directamente en el TabBar
            TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFFFF6600),
              indicatorWeight: 3,
              labelColor: Colors.white,
              unselectedLabelColor: const Color(0xFF888888),
              labelStyle: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
              tabs: const [
                Tab(
                  text: 'Explorar',
                  icon: Icon(Icons.explore_outlined, size: 22),
                ),
                Tab(
                  text: 'Mi Lista',
                  icon: Icon(Icons.bookmark_border_rounded, size: 22),
                ),
                Tab(
                  text: 'Seguir Viendo',
                  icon: Icon(Icons.play_circle_outline_rounded, size: 22),
                ),
                Tab(
                  text: 'Membresías',
                  icon: Icon(Icons.star_border_rounded, size: 22),
                ),
                Tab(
                  text: 'Configuración',
                  icon: Icon(Icons.settings_outlined, size: 22),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}