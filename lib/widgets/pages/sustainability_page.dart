import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/footer_section.dart';
import 'package:nelismeka/widgets/sustainability_section.dart';

class SustainabilityPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const SustainabilityPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SustainabilitySection(),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}
