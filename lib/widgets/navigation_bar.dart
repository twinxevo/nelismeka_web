import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/hero_section.dart';

class TopNavigationBar extends StatelessWidget {
  final VoidCallback onHomePressed;
  final VoidCallback onAboutPressed;
  final VoidCallback onProductsPressed;
  final VoidCallback onWhyUsPressed;
  final VoidCallback onProcessPressed;
  final VoidCallback onContactPressed;
  final VoidCallback onSustainabilityPressed;
  //final GlobalKey<ScaffoldState> scaffoldKey;

  const TopNavigationBar({
    super.key,
    required this.onHomePressed,
    required this.onAboutPressed,
    required this.onProductsPressed,
    required this.onWhyUsPressed,
    required this.onProcessPressed,
    //required this.scaffoldKey,
    required this.onContactPressed,
    required this.onSustainabilityPressed,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 768) {
          return _DesktopNavigationBar(
            onHomePressed: onHomePressed,
            onAboutPressed: onAboutPressed,
            onProductsPressed: onProductsPressed,
            onWhyUsPressed: onWhyUsPressed,
            onProcessPressed: onProcessPressed,
            onContactPressed: onContactPressed,
            onSustainabilityPressed: onSustainabilityPressed,
          );
        } else {
          return _MobileNavigationBar(
            onHomePressed: onHomePressed,
            onAboutPressed: onAboutPressed,
            onProductsPressed: onProductsPressed,
            onWhyUsPressed: onWhyUsPressed,
            onProcessPressed: onProcessPressed,
            onContactPressed: onContactPressed,
            onSustainabilityPressed: onSustainabilityPressed,
            //scaffoldKey: scaffoldKey,
          );
        }
      },
    );
  }
}

class _DesktopNavigationBar extends StatelessWidget {
  final VoidCallback onHomePressed;
  final VoidCallback onAboutPressed;
  final VoidCallback onProductsPressed;
  final VoidCallback onWhyUsPressed;
  final VoidCallback onProcessPressed;
  final VoidCallback onContactPressed;
  final VoidCallback onSustainabilityPressed;

  const _DesktopNavigationBar({
    required this.onHomePressed,
    required this.onAboutPressed,
    required this.onProductsPressed,
    required this.onWhyUsPressed,
    required this.onProcessPressed,
    required this.onContactPressed,
    required this.onSustainabilityPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //Image.asset('assets/logo.png', scale: 20),
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => HeroSection(
                    onExplorePressed: () {},
                    onQuotePressed: () {},
                  ),
                ),
              );
            },
            child: Row(
              children: [
                Image.asset('assets/logo.png', height: 32),
                const SizedBox(width: 10),
                const Text(
                  'Nelismeka',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _NavButton(text: '', onPressed: onHomePressed),
              const SizedBox(width: 12),
              _NavButton(text: 'About', onPressed: onAboutPressed),
              const SizedBox(width: 12),
              _NavButton(text: 'Products', onPressed: onProductsPressed),
              const SizedBox(width: 12),
              _NavButton(text: 'Why Us', onPressed: onWhyUsPressed),
              const SizedBox(width: 12),
              _NavButton(text: 'Process', onPressed: onProcessPressed),
              const SizedBox(width: 12),
              _NavButton(
                text: 'Sustainability',
                onPressed: onSustainabilityPressed,
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: onContactPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3498DB),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Contact Us'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MobileNavigationBar extends StatelessWidget {
  final VoidCallback onHomePressed;
  final VoidCallback onAboutPressed;
  final VoidCallback onProductsPressed;
  final VoidCallback onWhyUsPressed;
  final VoidCallback onProcessPressed;
  final VoidCallback onContactPressed;
  final VoidCallback onSustainabilityPressed;
  //final GlobalKey<ScaffoldState> scaffoldKey;

  const _MobileNavigationBar({
    required this.onHomePressed,
    required this.onAboutPressed,
    required this.onProductsPressed,
    required this.onWhyUsPressed,
    required this.onProcessPressed,
    required this.onContactPressed,
    required this.onSustainabilityPressed,
    //required this.scaffoldKey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Nelismeka',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              //currentState?.openEndDrawer();
            },
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _NavButton({required this.text, required this.onPressed});

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: Text(
          widget.text,
          style: TextStyle(
            color: _isHovered
                ? const Color(0xFF3498DB)
                : const Color(0xFF2C3E50),
            fontWeight: _isHovered ? FontWeight.w600 : FontWeight.normal,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
