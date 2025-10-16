import 'package:flutter/material.dart';
// Importar las páginas
import 'pages/home.dart';
import 'pages/school.dart';
import 'pages/business.dart';
import 'pages/contabilidad.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bottom Navigation Demo',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Lista de pantallas importadas
  final List<Widget> _pages = <Widget>[
    const Home(),
    const School(),
    const Business(),
    const Contabilidad()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Colores para cada ícono cuando está seleccionado
  final List<Color> _iconColors = [
    Colors.red,
    Colors.green,
    Colors.orange,
    Colors.purple,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actividad 16'),
        backgroundColor: Colors.blueAccent,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home,
                color: _selectedIndex == 0 ? _iconColors[0] : Colors.grey),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school,
                color: _selectedIndex == 1 ? _iconColors[1] : Colors.grey),
            label: 'School',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business,
                color: _selectedIndex == 2 ? _iconColors[2] : Colors.grey),
            label: 'Business',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance,
                color: _selectedIndex == 3 ? _iconColors[3] : Colors.grey),
            label: 'Contabilidad',
          ),
        ],
      ),
    );
  }
}
