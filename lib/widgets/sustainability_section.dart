import 'package:flutter/material.dart';

class SustainabilitySection extends StatelessWidget {
  const SustainabilitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF27AE60), Color(0xFF229954)],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: 0.4,
                  child: Image.asset(
                    'assets/wheat.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(color: Colors.white.withOpacity(0.05));
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 80,
                  horizontal: 60,
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Sustainability',
                        style: TextStyle(
                          color: Color(0xFF27AE60),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Committed to Sustainable Agriculture',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 600,
                      child: Text(
                        'At Nelismeka, we believe in responsible farming practices that protect our environment and ensure long-term agricultural sustainability. Our commitment to eco-friendly operations extends from farm to port, ensuring minimal environmental impact while delivering premium quality products.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth > 900) {
                          return const _DesktopSustainabilityCards();
                        } else {
                          return const _MobileSustainabilityCards();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopSustainabilityCards extends StatelessWidget {
  const _DesktopSustainabilityCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Expanded(
          child: SustainabilityCard(
            icon: Icons.check_circle,
            title: 'Responsible Sourcing',
            description:
                'We partner with farmers who share our commitment to sustainable agriculture, ensuring ethical practices and environmental stewardship throughout our supply chain.',
          ),
        ),
        SizedBox(width: 30),
        Expanded(
          child: SustainabilityCard(
            icon: Icons.recycling,
            title: 'Waste Reduction',
            description:
                'Our operations prioritize waste minimization through efficient processing, packaging optimization, and responsible resource management at every stage.',
          ),
        ),
        SizedBox(width: 30),
        Expanded(
          child: SustainabilityCard(
            icon: Icons.co2,
            title: 'Carbon Conscious',
            description:
                'We actively work to reduce our carbon footprint through sustainable logistics, energy-efficient processes, and support for carbon offset initiatives.',
          ),
        ),
      ],
    );
  }
}

class _MobileSustainabilityCards extends StatelessWidget {
  const _MobileSustainabilityCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SustainabilityCard(
          icon: Icons.check_circle,
          title: 'Responsible Sourcing',
          description:
              'We partner with farmers who share our commitment to sustainable agriculture, ensuring ethical practices and environmental stewardship throughout our supply chain.',
        ),
        SizedBox(height: 20),
        SustainabilityCard(
          icon: Icons.recycling,
          title: 'Waste Reduction',
          description:
              'Our operations prioritize waste minimization through efficient processing, packaging optimization, and responsible resource management at every stage.',
        ),
        SizedBox(height: 20),
        SustainabilityCard(
          icon: Icons.co2,
          title: 'Carbon Conscious',
          description:
              'We actively work to reduce our carbon footprint through sustainable logistics, energy-efficient processes, and support for carbon offset initiatives.',
        ),
      ],
    );
  }
}

class SustainabilityCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const SustainabilityCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF27AE60).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF27AE60), size: 30),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class SustainabilitySection extends StatelessWidget {
//   const SustainabilitySection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: SingleChildScrollView(
//         child: Container(
//           width: double.infinity,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [const Color(0xFF27AE60), const Color(0xFF229954)],
//             ),
//           ),
//           child: Stack(
//             children: [
//               Positioned.fill(
//                 child: Opacity(
//                   opacity: 0.4,
//                   child: Image.asset(
//                     'assets/wheat.jpg',
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.05),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 80,
//                   horizontal: 60,
//                 ),
//                 child: Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 8,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(
//                         'Sustainability',
//                         style: TextStyle(
//                           color: const Color(0xFF27AE60),
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 30),
//                     Text(
//                       'Committed to Sustainable Agriculture',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 36,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         height: 1.2,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     SizedBox(
//                       width: 600,
//                       child: Text(
//                         'At Nelismeka, we believe in responsible farming practices that protect our environment and ensure long-term agricultural sustainability. Our commitment to eco-friendly operations extends from farm to port, ensuring minimal environmental impact while delivering premium quality products.',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Colors.white.withOpacity(0.9),
//                           height: 1.6,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 60),
//                     LayoutBuilder(
//                       builder: (context, constraints) {
//                         if (constraints.maxWidth > 900) {
//                           return _DesktopSustainabilityCards();
//                         } else {
//                           return _MobileSustainabilityCards();
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _DesktopSustainabilityCards extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: SustainabilityCard(
//             icon: Icons.check_circle,
//             title: 'Responsible Sourcing',
//             description:
//                 'We partner with farmers who share our commitment to sustainable agriculture, ensuring ethical practices and environmental stewardship throughout our supply chain.',
//           ),
//         ),
//         const SizedBox(width: 30),
//         Expanded(
//           child: SustainabilityCard(
//             icon: Icons.recycling,
//             title: 'Waste Reduction',
//             description:
//                 'Our operations prioritize waste minimization through efficient processing, packaging optimization, and responsible resource management at every stage.',
//           ),
//         ),
//         const SizedBox(width: 30),
//         Expanded(
//           child: SustainabilityCard(
//             icon: Icons.co2,
//             title: 'Carbon Conscious',
//             description:
//                 'We actively work to reduce our carbon footprint through sustainable logistics, energy-efficient processes, and support for carbon offset initiatives.',
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _MobileSustainabilityCards extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SustainabilityCard(
//           icon: Icons.check_circle,
//           title: 'Responsible Sourcing',
//           description:
//               'We partner with farmers who share our commitment to sustainable agriculture, ensuring ethical practices and environmental stewardship throughout our supply chain.',
//         ),
//         const SizedBox(height: 20),
//         SustainabilityCard(
//           icon: Icons.recycling,
//           title: 'Waste Reduction',
//           description:
//               'Our operations prioritize waste minimization through efficient processing, packaging optimization, and responsible resource management at every stage.',
//         ),
//         const SizedBox(height: 20),
//         SustainabilityCard(
//           icon: Icons.co2,
//           title: 'Carbon Conscious',
//           description:
//               'We actively work to reduce our carbon footprint through sustainable logistics, energy-efficient processes, and support for carbon offset initiatives.',
//         ),
//       ],
//     );
//   }
// }

// class SustainabilityCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String description;

//   const SustainabilityCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.description,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(30),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.95),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             spreadRadius: 0,
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Container(
//             width: 60,
//             height: 60,
//             decoration: BoxDecoration(
//               color: const Color(0xFF27AE60).withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(icon, color: const Color(0xFF27AE60), size: 30),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF2C3E50),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             description,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 14,
//               color: Colors.grey[600],
//               height: 1.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
