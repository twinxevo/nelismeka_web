import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/contact_section.dart';
import 'package:nelismeka/widgets/footer_section.dart';

class ContactPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const ContactPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ContactSection(),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}
