import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/responsive.dart';

class InformationsPage extends StatefulWidget {
  const InformationsPage({super.key});

  @override
  State<InformationsPage> createState() => _InformationsPageState();
}

class _InformationsPageState extends State<InformationsPage> {
  final _formKey = GlobalKey<FormState>();

  String? _smoker;          // Oui / Non / Ancien fumeur
  String? _asthma;          // Oui / Non
  String? _familyHistory;   // Oui / Non
  String? _workExposure;    // Non / Occasionnelle / Régulière
  String? _sports;          // Jamais / 1-2 / 3+
  final _otherConditionsCtrl = TextEditingController();

  @override
  void dispose() {
    _otherConditionsCtrl.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informations enregistrées')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      builder: (context, maxWidth, maxHeight) {
        final contentWidth = maxWidth > 900 ? 900.0 : maxWidth * 0.96;

        return Center(
          child: SizedBox(
            width: contentWidth,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Informations respiratoires',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Répondez à ces questions pour personnaliser votre suivi SmartBreath.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Layout 2 colonnes type maquette carte bancaire
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > 700;

                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _FormFieldsColumn(this)),
                              const SizedBox(width: 20),
                              const _IllustrationCard(),
                            ],
                          );
                        }

                        return Column(
                          children: const [
                            _FormFieldsColumnPlaceholder(),
                            SizedBox(height: 20),
                            _IllustrationCard(),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        onPressed: _onSubmit,
                        child: const Text(
                          'Enregistrer mes réponses',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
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

// ============= Colonne des champs =============

class _FormFieldsColumn extends StatelessWidget {
  final _InformationsPageState state;
  const _FormFieldsColumn(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _QuestionCard(
          icon: Icons.smoking_rooms,
          title: 'Êtes-vous fumeur ?',
          subtitle: 'Choisissez la situation qui vous décrit le mieux.',
          child: DropdownButtonFormField<String>(
            value: state._smoker,
            decoration: _inputDecoration(),
            items: const [
              DropdownMenuItem(value: 'non', child: Text('Non fumeur')),
              DropdownMenuItem(value: 'oui', child: Text('Fumeur actuel')),
              DropdownMenuItem(value: 'ancien', child: Text('Ancien fumeur')),
            ],
            onChanged: (v) => state.setState(() => state._smoker = v),
            validator: (v) => v == null ? 'Réponse requise' : null,
          ),
        ),
        const SizedBox(height: 14),

        _QuestionCard(
          icon: Icons.air,
          title: 'Avez-vous un asthme ou une BPCO ?',
          subtitle: 'Diagnostic confirmé par un professionnel de santé.',
          child: DropdownButtonFormField<String>(
            value: state._asthma,
            decoration: _inputDecoration(),
            items: const [
              DropdownMenuItem(value: 'non', child: Text('Non')),
              DropdownMenuItem(value: 'oui', child: Text('Oui')),
            ],
            onChanged: (v) => state.setState(() => state._asthma = v),
            validator: (v) => v == null ? 'Réponse requise' : null,
          ),
        ),
        const SizedBox(height: 14),

        _QuestionCard(
          icon: Icons.family_restroom,
          title: 'Antécédents familiaux respiratoires ?',
          subtitle: 'Asthme, BPCO, fibrose pulmonaire, etc.',
          child: DropdownButtonFormField<String>(
            value: state._familyHistory,
            decoration: _inputDecoration(),
            items: const [
              DropdownMenuItem(value: 'non', child: Text('Non')),
              DropdownMenuItem(value: 'oui', child: Text('Oui')),
            ],
            onChanged: (v) =>
                state.setState(() => state._familyHistory = v),
            validator: (v) => v == null ? 'Réponse requise' : null,
          ),
        ),
        const SizedBox(height: 14),

        _QuestionCard(
          icon: Icons.factory,
          title: 'Exposition au travail ?',
          subtitle:
              'Poussières, fumées, produits chimiques sur le lieu de travail.',
          child: DropdownButtonFormField<String>(
            value: state._workExposure,
            decoration: _inputDecoration(),
            items: const [
              DropdownMenuItem(value: 'non', child: Text('Non')),
              DropdownMenuItem(
                  value: 'occasionnelle', child: Text('Occasionnelle')),
              DropdownMenuItem(
                  value: 'régulière', child: Text('Régulière')),
            ],
            onChanged: (v) =>
                state.setState(() => state._workExposure = v),
            validator: (v) => v == null ? 'Réponse requise' : null,
          ),
        ),
        const SizedBox(height: 14),

        _QuestionCard(
          icon: Icons.directions_run,
          title: 'Pratique sportive',
          subtitle: 'Fréquence moyenne d’activité physique par semaine.',
          child: DropdownButtonFormField<String>(
            value: state._sports,
            decoration: _inputDecoration(),
            items: const [
              DropdownMenuItem(value: 'jamais', child: Text('Peu ou jamais')),
              DropdownMenuItem(
                  value: '1-2', child: Text('1–2 fois / semaine')),
              DropdownMenuItem(
                  value: '3+', child: Text('3 fois ou plus / semaine')),
            ],
            onChanged: (v) => state.setState(() => state._sports = v),
            validator: (v) => v == null ? 'Réponse requise' : null,
          ),
        ),
        const SizedBox(height: 14),

        _QuestionCard(
          icon: Icons.notes,
          title: 'Autres antécédents respiratoires',
          subtitle:
              'Par exemple : pneumonie, COVID sévère, chirurgie pulmonaire…',
          child: TextFormField(
            controller: state._otherConditionsCtrl,
            maxLines: 3,
            decoration: _inputDecoration().copyWith(
              hintText: 'Décrivez brièvement (facultatif)',
            ),
          ),
        ),
      ],
    );
  }

  static InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.background,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: AppColors.primary.withOpacity(0.4)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: AppColors.primary.withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide:
            const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    );
  }
}

// petit helper pour la version colonne sur petit écran
class _FormFieldsColumnPlaceholder extends StatelessWidget {
  const _FormFieldsColumnPlaceholder();

  @override
  Widget build(BuildContext context) {
    final state =
        context.findAncestorStateOfType<_InformationsPageState>()!;
    return _FormFieldsColumn(state);
  }
}

// ============= Carte illustration (côté droit) =============

class _IllustrationCard extends StatelessWidget {
  const _IllustrationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withOpacity(0.35),
            blurRadius: 26,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            left: -10,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.10),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.medical_services, color: Colors.white, size: 32),
                SizedBox(height: 12),
                Text(
                  'Vos préférences respiratoires',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Ces informations aident SmartBreath à mieux interpréter '
                  'vos données de souffle et vos alertes.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.white70,
                  ),
                ),
                Spacer(),
                Text(
                  'Prenez quelques secondes pour répondre avec précision.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============= Carte de question générique =============

class _QuestionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget child;

  const _QuestionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
