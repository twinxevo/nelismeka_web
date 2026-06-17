import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/footer_section.dart';

class CareerPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const CareerPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF3498DB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: screenHeight,
              color: const Color(0xFFF8F9FA),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Image.asset('assets/comingsoon.png')],
                ),
              ),
            ),
            FooterSection(onNavigate: onNavigate),
          ],
        ),
      ),
    );
  }
}
