import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/hero_section.dart';
import 'package:nelismeka/widgets/footer_section.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onExplore;
  final VoidCallback onQuote;
  final void Function(int) onNavigate;

  const HomePage({
    super.key,
    required this.onExplore,
    required this.onQuote,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          HeroSection(onExplorePressed: onExplore, onQuotePressed: onQuote),

          //const SizedBox(height: 80),
          FooterSection(onNavigate: onNavigate),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:nelismeka/widgets/hero_section.dart';

// class HomePage extends StatelessWidget {
//   final VoidCallback onExplore;
//   final VoidCallback onQuote;

//   const HomePage({super.key, required this.onExplore, required this.onQuote});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       child: HeroSection(onExplorePressed: onExplore, onQuotePressed: onQuote),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       child: const HeroSection(
//         //onExplorePressed: null, // Navigation handled by fixed header
//       ),
//     );
//   }
// }
