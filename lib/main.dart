import 'package:flutter/material.dart';
import 'core/colors.dart';

// Pages principales
import 'Pages/intro.dart';          // page d’intro
import 'Pages/connexion.dart';
import 'Pages/navigation.dart';    // page avec la barre de navigation
import 'Pages/statistiques.dart';  // utilisée comme onglet Stats
import 'Pages/profil.dart';        // si tu veux une route directe plus tard
import 'Pages/bracelet.dart';      // idem
import 'Pages/informations.dart';  // idem

void main() {
  runApp(const SmartBreathApp());
}

class SmartBreathApp extends StatelessWidget {
  const SmartBreathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartBreath',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
      ),
      home: const IntroPage(),
      routes: {
        '/connexion': (_) => const ConnexionPage(),
        '/navigation': (_) => const NavigationPage(),
        '/statistiques': (_) => const StatistiquesPage(),
        // routes directes optionnelles :
        '/profil': (_) => const ProfilPage(),
        '/bracelet': (_) => const BraceletPage(),
        '/informations': (_) => const InformationsPage(),
      },
    );
  }
}
