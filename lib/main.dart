import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nelismeka/widgets/fixed_navigation_bar.dart';
import 'package:nelismeka/widgets/pages/about_page.dart';
import 'package:nelismeka/widgets/pages/career_page.dart';
import 'package:nelismeka/widgets/pages/contact_page.dart';
import 'package:nelismeka/widgets/pages/home_page.dart';
import 'package:nelismeka/widgets/pages/process_page.dart';
import 'package:nelismeka/widgets/pages/product_page.dart';
import 'package:nelismeka/widgets/pages/sustainability_page.dart';
import 'package:nelismeka/widgets/pages/why_us.dart';

void main() {
  runApp(const NelismekaApp());
}

class NelismekaApp extends StatelessWidget {
  const NelismekaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nelismeka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const MainLayout(),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();

    _pages.addAll([
      HomePage(
        onExplore: () => navigateToPage(2),
        onQuote: () => navigateToPage(7),
        onNavigate: navigateToPage,
      ),
      AboutPage(onNavigate: navigateToPage),
      ProductsPage(onNavigate: navigateToPage),
      WhyUsPage(onNavigate: navigateToPage),
      ProcessPage(onNavigate: navigateToPage),
      SustainabilityPage(onNavigate: navigateToPage),
      CareerPage(onNavigate: navigateToPage),
      ContactPage(onNavigate: navigateToPage),
    ]);
  }
  // final List<Widget> _pages = [
  //   HomePage(onExplore: () {  }, onQuote: () {  },),
  //   const AboutPage(),
  //   const ProductsPage(),
  //   const WhyUsPage(),
  //   const ProcessPage(),
  //   const SustainabilityPage(),
  //   const ContactPage(),
  // ];

  void navigateToPage(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background with blur effect
          Container(
            decoration: BoxDecoration(color: Colors.grey[50]),
            child: Opacity(
              opacity: 0.3,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.withOpacity(0.1),
                      Colors.green.withOpacity(0.1),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Main content
          Column(
            children: [
              // Fixed navigation bar
              FixedNavigationBar(
                currentIndex: _currentIndex,
                onNavigate: navigateToPage,
              ),

              // Page content
              Expanded(child: _pages[_currentIndex]),

              // Footer with navigation callback
              //FooterSection(onNavigate: navigateToPage),
            ],
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:nelismeka/widgets/about_section.dart';
// import 'package:nelismeka/widgets/contact_section.dart';
// import 'package:nelismeka/widgets/footer_section.dart';
// import 'package:nelismeka/widgets/hero_section.dart';
// import 'package:nelismeka/widgets/navigation_bar.dart';
// import 'package:nelismeka/widgets/process_section.dart';
// import 'package:nelismeka/widgets/products_section.dart';
// import 'package:nelismeka/widgets/sustainability_section.dart';
// import 'package:nelismeka/widgets/why_us_section.dart';
// import 'package:scroll_to_index/scroll_to_index.dart';

// void main() {
//   runApp(const NelismekaApp());
// }

// class NelismekaApp extends StatelessWidget {
//   const NelismekaApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Nelismeka',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         //textTheme: GoogleFonts.poppinsTextTheme(),
//       ),
//       home: const HomePage(),
//     );
//   }
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       endDrawer: Drawer(
//         child: Container(
//           color: Colors.white,
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//               DrawerHeader(
//                 decoration: const BoxDecoration(color: Color(0xFF3498DB)),
//                 child: const Text(
//                   'Nelismeka',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               ListTile(
//                 title: const Text('Home'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_homeKey);
//                 },
//               ),
//               ListTile(
//                 title: const Text('About'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_aboutKey);
//                 },
//               ),
//               ListTile(
//                 title: const Text('Products'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_productsKey);
//                 },
//               ),
//               ListTile(
//                 title: const Text('Why Us'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_whyUsKey);
//                 },
//               ),
//               ListTile(
//                 title: const Text('Process'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_processKey);
//                 },
//               ),
//               ListTile(
//                 title: const Text('Sustainability'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_sustainabilityKey);
//                 },
//               ),
//               ListTile(
//                 title: const Text('Contact'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   //scrollToSection(_contactKey);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           TopNavigationBar(
//             onHomePressed: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => HeroSection()),
//               );
//             },
//             onAboutPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => AboutSection()),
//               );
//             },
//             onProductsPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => ProductsSection()),
//               );
//             },
//             onWhyUsPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => WhyUsSection()),
//               );
//             },
//             onProcessPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => ProcessSection()),
//               );
//             },
//             onContactPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => ContactSection()),
//               );
//             },
//             onSustainabilityPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => SustainabilitySection()),
//               );
//             },
//           ),
//           const Expanded(
//             child: SingleChildScrollView(
//               child: Column(children: [HeroSection(), FooterSection()]),
//             ),
//           ),
//         ],
//       ),
//     );

//     // SingleChildScrollView(
//     //   controller: _scrollController,
//     //   child: Column(
//     //     children: [
//     //       TopNavigationBar(
//     //         scaffoldKey: _scaffoldKey,
//     //         onHomePressed: () => scrollToSection(_homeKey),
//     //         onAboutPressed: () => scrollToSection(_aboutKey),
//     //         onProductsPressed: () => scrollToSection(_productsKey),
//     //         onWhyUsPressed: () => scrollToSection(_whyUsKey),
//     //         onProcessPressed: () => scrollToSection(_processKey),
//     //         onSustainabilityPressed: () =>
//     //             scrollToSection(_sustainabilityKey),
//     //         onContactPressed: () => scrollToSection(_contactKey),
//     //       ),
//     //       AutoScrollTag(
//     //         key: _homeKey,
//     //         controller: _scrollController,
//     //         index: 0,
//     //         child: HeroSection(
//     //           onExplorePressed: () => scrollToSection(_productsKey),
//     //           onContactPressed: () => scrollToSection(_contactKey),
//     //         ),
//     //       ),
//     //       AutoScrollTag(
//     //         key: _aboutKey,
//     //         controller: _scrollController,
//     //         index: 2,
//     //         child: const AboutSection(),
//     //       ),
//     //       AutoScrollTag(
//     //         key: _productsKey,
//     //         controller: _scrollController,
//     //         index: 1,
//     //         child: const ProductsSection(),
//     //       ),

//     //       AutoScrollTag(
//     //         key: _whyUsKey,
//     //         controller: _scrollController,
//     //         index: 3,
//     //         child: const WhyUsSection(),
//     //       ),
//     //       AutoScrollTag(
//     //         key: _processKey,
//     //         controller: _scrollController,
//     //         index: 4,
//     //         child: const ProcessSection(),
//     //       ),
//     //       AutoScrollTag(
//     //         key: _sustainabilityKey,
//     //         controller: _scrollController,
//     //         index: 5,
//     //         child: const SustainabilitySection(),
//     //       ),
//     //       AutoScrollTag(
//     //         key: _contactKey,
//     //         controller: _scrollController,
//     //         index: 5,
//     //         child: const ContactSection(),
//     //       ),
//     //       const FooterSection(),
//     //     ],
//     //   ),
//     // ),
//     // );
//   }
// }
