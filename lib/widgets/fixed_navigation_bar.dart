import 'package:flutter/material.dart';

class FixedNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;

  const FixedNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 768) {
            return _DesktopNavigationBar(
              currentIndex: currentIndex,
              onNavigate: onNavigate,
            );
          } else {
            return _MobileNavigationBar(
              currentIndex: currentIndex,
              onNavigate: onNavigate,
            );
          }
        },
      ),
    );
  }
}

class _DesktopNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;

  const _DesktopNavigationBar({
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo - clickable to return home
          GestureDetector(
            onTap: () => onNavigate(0),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3498DB),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset('assets/logo.png', height: 32),
                  ),
                  const SizedBox(width: 12),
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
          ),

          // Navigation links
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // _NavButton(
                    //   text: 'Home',
                    //   index: 0,
                    //   currentIndex: currentIndex,
                    //   onTap: onNavigate,
                    // ),
                    // const SizedBox(width: 12),
                    _NavButton(
                      text: 'About',
                      index: 1,
                      currentIndex: currentIndex,
                      onTap: onNavigate,
                    ),
                    const SizedBox(width: 12),
                    _NavButton(
                      text: 'Products',
                      index: 2,
                      currentIndex: currentIndex,
                      onTap: onNavigate,
                    ),
                    const SizedBox(width: 12),
                    _NavButton(
                      text: 'Why Us',
                      index: 3,
                      currentIndex: currentIndex,
                      onTap: onNavigate,
                    ),
                    const SizedBox(width: 12),
                    _NavButton(
                      text: 'Process',
                      index: 4,
                      currentIndex: currentIndex,
                      onTap: onNavigate,
                    ),
                    const SizedBox(width: 12),
                    _NavButton(
                      text: 'Sustainability',
                      index: 5,
                      currentIndex: currentIndex,
                      onTap: onNavigate,
                    ),
                    const SizedBox(width: 12),
                    _NavButton(
                      text: 'Career',
                      index: 6,
                      currentIndex: currentIndex,
                      onTap: onNavigate,
                    ),

                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () => onNavigate(7),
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;

  const _MobileNavigationBar({
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo - clickable to return home
          GestureDetector(
            onTap: () => onNavigate(0),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Row(
                children: [
                  Image.asset('assets/logo.png', height: 32),
                  const SizedBox(width: 8),
                  const Text(
                    'Nelismeka',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Mobile menu
          PopupMenuButton<int>(
            icon: const Icon(Icons.menu),
            onSelected: onNavigate,
            itemBuilder: (context) => [
              const PopupMenuItem(value: 0, child: Text('Home')),
              const PopupMenuItem(value: 1, child: Text('About')),
              const PopupMenuItem(value: 2, child: Text('Products')),
              const PopupMenuItem(value: 3, child: Text('Why Us')),
              const PopupMenuItem(value: 4, child: Text('Process')),
              const PopupMenuItem(value: 5, child: Text('Sustainability')),
              const PopupMenuItem(value: 6, child: Text('Career')),
              const PopupMenuItem(value: 7, child: Text('Contact')),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String text;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const _NavButton({
    required this.text,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF3498DB).withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isActive
                  ? const Color(0xFF3498DB)
                  : const Color(0xFF2C3E50),
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
