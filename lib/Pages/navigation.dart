import 'package:flutter/material.dart';
import '../core/colors.dart';
import 'statistiques.dart';
import 'profil.dart';
import 'bracelet.dart';
import 'informations.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _currentIndex = 0;

  // Ordre des pages : Profil, Statistiques, Informations, Bracelet
  final _pages = const [
    ProfilPage(),
    StatistiquesPage(),
    InformationsPage(),
    BraceletPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.white70,
        showUnselectedLabels: true,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights),
            label: 'Stats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Infos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.watch),
            label: 'Bracelet',
          ),
        ],
      ),
    );
  }
}
