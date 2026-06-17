import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/footer_section.dart';
import 'package:nelismeka/widgets/why_us_section.dart';

class WhyUsPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const WhyUsPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          WhyUsSection(),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}
