import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/about_section.dart';
import 'package:nelismeka/widgets/footer_section.dart';

class AboutPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const AboutPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AboutSection(),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}
