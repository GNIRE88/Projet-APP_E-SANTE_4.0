import 'package:flutter/material.dart';
import 'colors.dart';

class ResponsiveScaffold extends StatelessWidget {
  final Widget Function(
    BuildContext context,
    double maxWidth,
    double maxHeight,
  ) builder;

  const ResponsiveScaffold({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth;
            final maxHeight = constraints.maxHeight;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: maxHeight - 32),
                child: builder(context, maxWidth, maxHeight),
              ),
            );
          },
        ),
      ),
    );
  }
}
