import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onExplorePressed;
  final VoidCallback onQuotePressed;

  const HeroSection({
    super.key,
    required this.onExplorePressed,
    required this.onQuotePressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 768;

        return Container(
          width: double.infinity,
          height: isDesktop ? 750 : screenHeight,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: const AssetImage('assets/background.jpg'),
              fit: BoxFit.fill,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.4),
                BlendMode.darken,
              ),
            ),
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 60 : 20,
                  ),
                  child: SelectionArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Exporting Quality to the World',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isDesktop ? 56 : 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'High-quality honey, beeswax, cashew nuts, sesame seeds, and annatto seeds sourced from trusted Nigerian & Cameroon farms and beekeepers, delivered to international markets for their purity, consistency, and superior quality.\n(For other none listed produce, please contact us by clicking on the "Get a Quote")',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isDesktop ? 20 : 16,
                            color: Colors.white.withOpacity(0.9),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: onExplorePressed,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3498DB),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Explore Products →'),
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton(
                              onPressed: onQuotePressed,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Get a Quote'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// class HeroSection extends StatelessWidget {
//   final VoidCallback onExplorePressed;
//   final VoidCallback onQuotePressed;

//   const HeroSection({
//     super.key,
//     required this.onExplorePressed,
//     required this.onQuotePressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return SingleChildScrollView(
//           child: Container(
//             width: double.infinity,

//             height: constraints.maxWidth > 768 ? 700 : 600,
//             decoration: BoxDecoration(
//               image: DecorationImage(
//                 image: const AssetImage('assets/background.jpg'),
//                 fit: BoxFit.cover,
//                 colorFilter: ColorFilter.mode(
//                   Colors.black.withOpacity(0.4),
//                   BlendMode.darken,
//                 ),
//               ),
//             ),
//             child: Stack(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(0.6),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Center(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: constraints.maxWidth > 768 ? 60 : 20,
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           'Exporting Quality to the World',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: constraints.maxWidth > 768 ? 56 : 32,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                             height: 1.2,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Text(
//                           'High-quality honey, beeswax, cashew nuts, sesame seeds, and annatto seeds sourced from trusted Nigerian & Cameroon farms and beekeepers, delivered to international markets for their purity, consistency, and superior quality.\n(For other none listed produce, please contact us by clicking on the "Get a Quote")',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: constraints.maxWidth > 768 ? 20 : 16,
//                             color: Colors.white.withOpacity(0.9),
//                             height: 1.5,
//                           ),
//                         ),
//                         const SizedBox(height: 40),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             ElevatedButton(
//                               onPressed: onExplorePressed,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF3498DB),
//                                 foregroundColor: Colors.white,
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 30,
//                                   vertical: 16,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               child: const Text('Explore Products →'),
//                             ),
//                             const SizedBox(width: 10),
//                             OutlinedButton(
//                               onPressed: onQuotePressed,
//                               style: OutlinedButton.styleFrom(
//                                 foregroundColor: Colors.white,
//                                 side: const BorderSide(color: Colors.white),
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 30,
//                                   vertical: 16,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               child: const Text('Get a Quote'),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class HeroSection extends StatelessWidget {
//   //final VoidCallback onExplorePressed;
//   //final VoidCallback onContactPressed;

//   const HeroSection({
//     super.key,
//     //required this.onExplorePressed,
//     //required this.onContactPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return SingleChildScrollView(
//           child: Container(
//             width: double.infinity,
//             height: constraints.maxWidth > 768 ? 700 : 600,

//             decoration: BoxDecoration(
//               image: DecorationImage(
//                 image: const AssetImage('assets/background.jpg'),
//                 fit: BoxFit.cover,
//                 colorFilter: ColorFilter.mode(
//                   Colors.black.withOpacity(0.4),
//                   BlendMode.darken,
//                 ),
//               ),
//             ),

//             child: Stack(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(0.6),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Center(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: constraints.maxWidth > 768 ? 60 : 20,
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           'Exporting Quality to the World',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: constraints.maxWidth > 768 ? 56 : 32,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                             height: 1.2,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Text(
//                           'High-quality honey, beeswax, cashew nuts, sesame seeds, and annatto seeds sourced from trusted Nigerian & Cameroon farms and beekeepers, delivered to international markets for their purity, consistency, and superior quality.\n(For other none listed produce, please contact us by clicking on the "Get a Quote")',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: constraints.maxWidth > 768 ? 20 : 16,
//                             color: Colors.white.withOpacity(0.9),
//                             height: 1.5,
//                           ),
//                         ),
//                         const SizedBox(height: 40),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             ElevatedButton(
//                               onPressed: () {},
//                               //onExplorePressed,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF3498DB),
//                                 foregroundColor: Colors.white,
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 30,
//                                   vertical: 16,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               child: Text(
//                                 'Explore Products →',
//                                 style: TextStyle(
//                                   fontSize: constraints.maxWidth > 768
//                                       ? 16
//                                       : 14,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             OutlinedButton(
//                               onPressed: () {},
//                               //onContactPressed,
//                               style: OutlinedButton.styleFrom(
//                                 foregroundColor: Colors.white,
//                                 side: const BorderSide(color: Colors.white),
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 30,
//                                   vertical: 16,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               child: Text(
//                                 'Get a Quote',
//                                 style: TextStyle(
//                                   fontSize: constraints.maxWidth > 768
//                                       ? 16
//                                       : 14,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
