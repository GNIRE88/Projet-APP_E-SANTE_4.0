import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/responsive.dart';

class StatistiquesPage extends StatelessWidget {
  const StatistiquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      builder: (context, maxWidth, maxHeight) {
        final isWide = maxWidth > 900;
        final contentWidth = maxWidth > 1100 ? 1100.0 : maxWidth * 0.96;

        return Container(
          color: AppColors.background, // même fond que le reste de l’app
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: contentWidth,
              margin: const EdgeInsets.only(top: 16, bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF05050A), // gros bloc dark
                borderRadius: BorderRadius.circular(24),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Titre
                    const Text(
                      'Statistiques respiratoires',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Suivi de votre état respiratoire et de vos constantes vitales',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Bloc principal : poumon gauche + courbe + carte droite
                    if (isWide)
                      _WideTopSection(maxHeight: maxHeight)
                    else
                      const _NarrowTopSection(),

                    const SizedBox(height: 20),

                    // Cartes de stats (fréquence, temp, SpO2)
                    const _VitalsSection(),

                    const SizedBox(height: 20),

                    // Nouveaux blocs : risque + prochain contrôle
                    const _RiskLevelCard(),
                    const SizedBox(height: 12),
                    const _NextCheckCard(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ================= TOP SECTION =================

class _WideTopSection extends StatelessWidget {
  final double maxHeight;
  const _WideTopSection({required this.maxHeight});

  @override
  Widget build(BuildContext context) {
    final topHeight = maxHeight * 0.45;

    return SizedBox(
      height: topHeight,
      child: Row(
        children: [
          // GROSSE CARTE GAUCHE : image poumon.jpg + mini infos
          const Expanded(
            flex: 4,
            child: _LungMainCard(),
          ),
          const SizedBox(width: 16),
          // COLONNE DROITE : courbe + carte image poumon2.jpg
          Expanded(
            flex: 5,
            child: Column(
              children: const [
                Flexible(
                  flex: 3,
                  child: _HealthCurveCard(),
                ),
                SizedBox(height: 12),
                Flexible(
                  flex: 2,
                  child: _RightLungInfoCard(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NarrowTopSection extends StatelessWidget {
  const _NarrowTopSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _LungMainCard(),
        SizedBox(height: 16),
        _HealthCurveCard(),
        SizedBox(height: 12),
        _RightLungInfoCard(),
      ],
    );
  }
}

// GROSSE CARTE GAUCHE (poumon.jpg)
class _LungMainCard extends StatelessWidget {
  const _LungMainCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [Color(0xFF1B1429), Color(0xFF141727)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            // Image poumon.jpg
            Expanded(
              flex: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.asset(
                  'assets/image/poumon.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Texte à droite
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'État respiratoire global',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Vos dernières mesures indiquent une respiration stable, '
                    'avec une bonne capacité pulmonaire pour vos activités quotidiennes.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      _StatusChip(
                        label: 'Stable',
                        color: Colors.greenAccent,
                      ),
                      SizedBox(width: 8),
                      _StatusChip(
                        label: 'Dernière analyse : il y a 2 h',
                        color: Colors.orangeAccent,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CARTE COURBE (fond dark + fausse courbe)
class _HealthCurveCard extends StatelessWidget {
  const _HealthCurveCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF11131C),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 20,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre + filtre jours
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Courbe de santé respiratoire',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: Colors.white10,
                  ),
                  child: const Text(
                    '7 derniers jours',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Indice global',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '82 / 100',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            // Zone de courbe
            SizedBox(
              height: 140,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF24133B), Color(0xFF15162A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: CustomPaint(
                  painter: _FakeCurvePainter(),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Légende simple
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Lun',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
                Text('Mar',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
                Text('Mer',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
                Text('Jeu',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
                Text('Ven',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
                Text('Sam',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
                Text('Dim',
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Carte à droite avec poumon2.jpg
class _RightLungInfoCard extends StatelessWidget {
  const _RightLungInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF14141F),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 18,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/image/poumon2.jpg',
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Résumé respiratoire',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Aucune anomalie significative détectée.\n'
                    'Vos prochains contrôles sont recommandés dans 3 jours.',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= VITALS SECTION =================

class _VitalsSection extends StatelessWidget {
  const _VitalsSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;

        final children = const [
          _VitalCard(
            title: 'Fréquence cardiaque',
            value: '76',
            unit: 'bpm',
            icon: Icons.favorite,
            gradient: LinearGradient(
              colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          _VitalCard(
            title: 'Température',
            value: '36.7',
            unit: '°C',
            icon: Icons.thermostat,
            gradient: LinearGradient(
              colors: [Color(0xFF36D1DC), Color(0xFF5B86E5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          _VitalCard(
            title: 'Saturation O₂',
            value: '98',
            unit: '%',
            icon: Icons.bubble_chart,
            gradient: LinearGradient(
              colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ];

        if (isWide) {
          return Row(
            children: [
              Expanded(child: children[0]),
              const SizedBox(width: 12),
              Expanded(child: children[1]),
              const SizedBox(width: 12),
              Expanded(child: children[2]),
            ],
          );
        }

        return Column(
          children: [
            children[0],
            const SizedBox(height: 12),
            children[1],
            const SizedBox(height: 12),
            children[2],
          ],
        );
      },
    );
  }
}

class _VitalCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Gradient gradient;

  const _VitalCard({
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFF11131C),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: gradient,
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        value,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        unit,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= FAKE CURVE PAINTER =================

class _FakeCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // lignes horizontales discrètes
    const steps = 4;
    for (int i = 1; i <= steps; i++) {
      final y = size.height * i / (steps + 1);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), bgPaint);
    }

    // courbe principale (violet)
    final path = Path();
    final points = [
      Offset(0, size.height * 0.7),
      Offset(size.width * 0.15, size.height * 0.5),
      Offset(size.width * 0.3, size.height * 0.6),
      Offset(size.width * 0.45, size.height * 0.3),
      Offset(size.width * 0.6, size.height * 0.55),
      Offset(size.width * 0.75, size.height * 0.4),
      Offset(size.width, size.height * 0.6),
    ];

    path.moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.quadraticBezierTo(
        points[i - 1].dx,
        points[i - 1].dy,
        points[i].dx,
        points[i].dy,
      );
    }

    final curvePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFFC371), Color(0xFF9D50BB)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, curvePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ================= CARTES SUPPLÉMENTAIRES =================

class _RiskLevelCard extends StatelessWidget {
  const _RiskLevelCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF11131C),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: const [
          Icon(Icons.shield_moon, color: Colors.amberAccent, size: 28),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Niveau de risque actuel : Faible\n'
              'Aucune alerte détectée, conservez vos habitudes actuelles.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NextCheckCard extends StatelessWidget {
  const _NextCheckCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF11131C),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: const [
          Icon(Icons.schedule, color: Colors.lightBlueAccent, size: 26),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Prochain contrôle recommandé : dans 3 jours\n'
              'Refaites un test complet si vous ressentez une gêne.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
