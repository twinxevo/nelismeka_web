import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/footer_section.dart';
import 'package:nelismeka/widgets/process_section.dart';

class ProcessPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const ProcessPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ProcessSection(),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}
