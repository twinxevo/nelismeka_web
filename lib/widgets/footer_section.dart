import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  final Function(int) onNavigate;

  const FooterSection({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF1A252F),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 768) {
            return _DesktopFooter(onNavigate: onNavigate);
          } else {
            return _MobileFooter(onNavigate: onNavigate);
          }
        },
      ),
    );
  }
}

class _DesktopFooter extends StatelessWidget {
  final Function(int) onNavigate;

  const _DesktopFooter({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 70),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(flex: 2, child: _CompanyInfo()),
              const SizedBox(width: 70),
              Expanded(flex: 1, child: _QuickLinks(onNavigate: onNavigate)),
              const SizedBox(width: 70),
              Expanded(flex: 1, child: _Services(onNavigate: onNavigate)),
              const SizedBox(width: 70),
              const Expanded(flex: 1, child: _Connect()),
            ],
          ),
          //const SizedBox(height: 3),
          Spacer(),
          const Divider(color: Color(0xFF34495E)),
          //const SizedBox(height: 5),
          _LegalLinks(onNavigate: onNavigate),
        ],
      ),
    );
  }
}

class _MobileFooter extends StatelessWidget {
  final Function(int) onNavigate;

  const _MobileFooter({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      child: Column(
        children: [
          //const _CompanyInfo(),
          //const SizedBox(height: 10),
          //_QuickLinks(onNavigate: onNavigate),
          //const SizedBox(height: 30),
          //_Services(onNavigate: onNavigate),
          //const SizedBox(height: 30),
          //const _Connect(),
          //const SizedBox(height: 10),
          //const Divider(color: Color(0xFF34495E)),
          //const SizedBox(height: 5),
          _LegalLinks(onNavigate: onNavigate),
        ],
      ),
    );
  }
}

class _CompanyInfo extends StatelessWidget {
  const _CompanyInfo();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset('assets/logo.png', height: 24),
            const SizedBox(width: 10),
            //const SizedBox(width: 12),
            const Text(
              'Nelismeka',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _Social(),
        // Text(
        //   'Exporting the best Nigeria & Cameroon Quality to the World',
        //   style: TextStyle(fontSize: 9, color: Colors.grey[400], height: 1.4),
        // ),
        const SizedBox(height: 10),
        Text(
          '© 2025 Nelismeka Ltd. All rights reserved.',
          style: TextStyle(fontSize: 10, color: Colors.grey[500]),
        ),
      ],
    );
  }
}

class _QuickLinks extends StatelessWidget {
  final Function(int) onNavigate;

  const _QuickLinks({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Links',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        _FooterLink(text: 'Career', pageIndex: 6, onNavigate: onNavigate),
        const SizedBox(height: 10),
        _FooterLink(text: 'About Us', pageIndex: 1, onNavigate: onNavigate),
        const SizedBox(height: 10),
        _FooterLink(text: 'Products', pageIndex: 2, onNavigate: onNavigate),
        const SizedBox(height: 10),
        _FooterLink(text: 'Why Us', pageIndex: 3, onNavigate: onNavigate),
      ],
    );
  }
}

class _Services extends StatelessWidget {
  final Function(int) onNavigate;

  const _Services({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Services',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        _FooterLink(
          text: 'Agricultural Export',
          pageIndex: 2,
          onNavigate: onNavigate,
        ),
        const SizedBox(height: 10),
        _FooterLink(
          text: 'Quality Assurance',
          pageIndex: 3,
          onNavigate: onNavigate,
        ),
        const SizedBox(height: 10),
        _FooterLink(
          text: 'Logistics Support',
          pageIndex: 4,
          onNavigate: onNavigate,
        ),
      ],
    );
  }
}

class _Connect extends StatelessWidget {
  const _Connect();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Connect',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Icon(Icons.email, color: Colors.grey[400]),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'info@nelismeka.com',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.location_on, color: Colors.grey[400]),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Nigeria',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Social extends StatelessWidget {
  const _Social();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // const Text(
        //   'Social',
        //   style: TextStyle(
        //     fontSize: 12,
        //     fontWeight: FontWeight.bold,
        //     color: Colors.white,
        //   ),
        // ),
        const SizedBox(height: 10),

        Row(
          children: [
            Image.asset('assets/x_logo.png', height: 24, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Nelismeka_',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Image.asset(
              'assets/instagram.png',
              height: 24,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Nelismeka_',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Image.asset('assets/linkedin.png', height: 24, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Nelismeka_',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LegalLinks extends StatelessWidget {
  final Function(int) onNavigate;

  const _LegalLinks({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _FooterLink(
          text: 'Privacy Policy',
          pageIndex: -1,
          onNavigate: onNavigate,
        ),
        const SizedBox(width: 20),
        Container(
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey[500],
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 20),
        _FooterLink(
          text: 'Terms of Service',
          pageIndex: -1,
          onNavigate: onNavigate,
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  final int pageIndex; // -1 for legal links that don't navigate
  final Function(int) onNavigate;

  const _FooterLink({
    required this.text,
    required this.pageIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (pageIndex >= 0) {
            onNavigate(pageIndex);
          } else {
            // Handle legal links (could show dialog or navigate to legal pages)
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$text - Coming soon'),
                backgroundColor: Colors.transparent,
              ),
            );
          }
        },
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[400],
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class FooterSection extends StatelessWidget {
//   const FooterSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       color: const Color(0xFF1A252F),
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           if (constraints.maxWidth > 768) {
//             return _DesktopFooter();
//           } else {
//             return _MobileFooter();
//           }
//         },
//       ),
//     );
//   }
// }

// class _DesktopFooter extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 60),
//       child: Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Expanded(flex: 2, child: _CompanyInfo()),
//               const SizedBox(width: 60),
//               const Expanded(flex: 1, child: _QuickLinks()),
//               const SizedBox(width: 60),
//               const Expanded(flex: 1, child: _Services()),
//               const SizedBox(width: 60),
//               const Expanded(flex: 1, child: _Connect()),
//             ],
//           ),
//           const SizedBox(height: 10),
//           const Divider(color: Color(0xFF34495E)),
//           const SizedBox(height: 20),
//           const _LegalLinks(),
//         ],
//       ),
//     );
//   }
// }

// class _MobileFooter extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
//       child: Column(
//         children: [
//           const _CompanyInfo(),
//           const SizedBox(height: 30),
//           const _QuickLinks(),
//           const SizedBox(height: 30),
//           const _Services(),
//           const SizedBox(height: 30),
//           const _Connect(),
//           const SizedBox(height: 30),
//           const Divider(color: Color(0xFF34495E)),
//           const SizedBox(height: 20),
//           const _LegalLinks(),
//         ],
//       ),
//     );
//   }
// }

// class _CompanyInfo extends StatelessWidget {
//   const _CompanyInfo();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Container(
//               width: 40,
//               height: 40,
//               decoration: BoxDecoration(
//                 color: const Color(0xFF3498DB),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Image.asset('assets/logo.png'),
//               //   const Icon(
//               //     Icons.agriculture,
//               //     color: Colors.white,
//               //     size: 24,
//               //   ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Nelismeka',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 15),
//         Text(
//           'Exporting Nigeria & Cameroon Quality to the World',
//           style: TextStyle(fontSize: 14, color: Colors.grey[400], height: 1.4),
//         ),
//         const SizedBox(height: 20),
//         Text(
//           '© 2025 Nelismeka Investment Ltd. All rights reserved.',
//           style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//         ),
//       ],
//     );
//   }
// }

// class _QuickLinks extends StatelessWidget {
//   const _QuickLinks();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Quick Links',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 15),
//         _FooterLink(text: 'About Us'),
//         const SizedBox(height: 8),
//         _FooterLink(text: 'Products'),
//         const SizedBox(height: 8),
//         _FooterLink(text: 'Why Us'),
//       ],
//     );
//   }
// }

// class _Services extends StatelessWidget {
//   const _Services();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Services',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 15),
//         _FooterLink(text: 'Agricultural Export'),
//         const SizedBox(height: 8),
//         _FooterLink(text: 'Quality Assurance'),
//         const SizedBox(height: 8),
//         _FooterLink(text: 'Logistics Support'),
//       ],
//     );
//   }
// }

// class _Connect extends StatelessWidget {
//   const _Connect();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Connect',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 15),
//         Row(
//           children: [
//             Icon(Icons.email, color: Colors.grey[400], size: 16),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Text(
//                 'info@nelismeka.com',
//                 style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Icon(Icons.location_on, color: Colors.grey[400], size: 16),
//             const SizedBox(width: 8),
//             Text(
//               'Nigeria',
//               style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _LegalLinks extends StatelessWidget {
//   const _LegalLinks();

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _FooterLink(text: 'Privacy Policy'),
//         const SizedBox(width: 20),
//         Container(
//           width: 4,
//           height: 4,
//           decoration: BoxDecoration(
//             color: Colors.grey[500],
//             shape: BoxShape.circle,
//           ),
//         ),
//         const SizedBox(width: 20),
//         _FooterLink(text: 'Terms of Service'),
//       ],
//     );
//   }
// }

// class _FooterLink extends StatelessWidget {
//   final String text;

//   const _FooterLink({required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       cursor: SystemMouseCursors.click,
//       child: GestureDetector(
//         onTap: () {
//           // Handle navigation or actions
//         },
//         child: Text(
//           text,
//           style: TextStyle(
//             fontSize: 14,
//             color: Colors.grey[400],
//             decoration: TextDecoration.none,
//           ),
//         ),
//       ),
//     );
//   }
// }
