import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/footer_section.dart';
import 'package:nelismeka/widgets/products_section.dart';

class ProductsPage extends StatelessWidget {
  final void Function(int) onNavigate;
  const ProductsPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ProductsSection(),
          FooterSection(onNavigate: onNavigate),
          // Container(
          //   width: double.infinity,
          //   color: Colors.white.withOpacity(0.9),
          //   child: const ProductsSection(),
          // ),
        ],
      ),
    );
  }
}
