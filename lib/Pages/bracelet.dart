import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/responsive.dart';

class BraceletPage extends StatelessWidget {
  const BraceletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      builder: (context, maxWidth, maxHeight) {
        final contentWidth = maxWidth > 500 ? 420.0 : maxWidth * 0.95;

        return Center(
          child: SizedBox(
            width: contentWidth,
            child: _BraceletContent(maxHeight: maxHeight),
          ),
        );
      },
    );
  }
}

class _BraceletContent extends StatelessWidget {
  final double maxHeight;
  const _BraceletContent({required this.maxHeight});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: maxHeight * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withOpacity(0.35),
            blurRadius: 30,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
        child: Column(
          children: [
            // Titre en haut
            const Text(
              'SmartBreath Band',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Transformez chaque respiration en donnée utile.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 28),

            // Image du bracelet au centre
            Expanded(
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: Image.asset(
                    'assets/image/bracelet.png', // mets ici ton image de bracelet
                    fit: BoxFit.contain,
                    height: maxHeight * 0.3,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Carte état de connexion (fond semi-transparent)
            const _ConnectionStatusOverlay(),

            const SizedBox(height: 18),

            // Carte scan & liste des appareils
            const _ScanDevicesCard(),

            const SizedBox(height: 12),

            // Dernière synchro
            const _LastSyncCard(),
          ],
        ),
      ),
    );
  }
}

// ====== État de connexion (overlay clair) ======

class _ConnectionStatusOverlay extends StatelessWidget {
  const _ConnectionStatusOverlay();

  @override
  Widget build(BuildContext context) {
    // à remplacer plus tard par l’état réel
    const bool connected = false;
    final Color dotColor = connected ? Colors.greenAccent : Colors.redAccent;
    final String statusText = connected ? 'Bracelet connecté' : 'Aucun bracelet connecté';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: const Icon(Icons.watch, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              statusText,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: dotColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ====== Scan & connexion (fonctionnalités précédentes) ======

class _ScanDevicesCard extends StatefulWidget {
  const _ScanDevicesCard();

  @override
  State<_ScanDevicesCard> createState() => _ScanDevicesCardState();
}

class _ScanDevicesCardState extends State<_ScanDevicesCard> {
  bool _isScanning = false;

  final List<String> _fakeDevices = [
    'SmartBreath Band 1',
    'SmartBreath Band 2',
    'Bracelet Santé BLE',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Bracelets disponibles',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _isScanning = !_isScanning;
                    });
                    // TODO : lancer/arrêter le scan BLE ici
                  },
                  icon: Icon(
                    _isScanning ? Icons.stop : Icons.search,
                    size: 18,
                    color: Colors.white,
                  ),
                  label: Text(
                    _isScanning ? 'Arrêter' : 'Scanner',
                    style: const TextStyle(color: Colors.white),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Activez le Bluetooth et gardez votre bracelet proche du téléphone.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _fakeDevices.length,
              separatorBuilder: (_, __) =>
                  Divider(color: Colors.white.withOpacity(0.18), height: 10),
              itemBuilder: (context, index) {
                final name = _fakeDevices[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    child:
                        const Icon(Icons.watch, color: Colors.white, size: 18),
                  ),
                  title: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                  subtitle: const Text(
                    'Touchez pour connecter',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right,
                      color: Colors.white70),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Connexion à $name...')),
                    );
                    // TODO : lancer la vraie connexion BLE ici
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ====== Dernière synchronisation ======

class _LastSyncCard extends StatelessWidget {
  const _LastSyncCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.20),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: const [
          Icon(Icons.sync, color: Colors.white, size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Dernière synchronisation : non disponible\n'
              'Les données du bracelet seront affichées ici après la première connexion.',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
