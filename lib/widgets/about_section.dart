import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF8F9FA),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 768) {
            return _DesktopAboutSection();
          } else {
            return _MobileAboutSection();
          }
        },
      ),
    );
  }
}

class _DesktopAboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: SingleChildScrollView(
        child: Container(
          color: const Color.fromARGB(255, 209, 234, 250),
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3498DB),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'About Us',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Building Bridges Between\nNigeria/Cameroon and the World',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'At Nelismeka, we pride ourselves on being a leading exporter of premium Nigerian & Cameroon agricultural products. With years of experience in international trade and agriculture, our team understands the unique demands and opportunities of global markets, ensuring that our honey, beeswax, cashew nuts, sesame seeds, annatto seeds, wheat, lentils, canola, chickpeas and other produce consistently meet the highest standards of quality and reliability.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'We work directly with trusted Nigerian & Cameroon farmers and beekeepers to ensure that every batch of honey, beeswax, cashew nuts, sesame seeds, annatto seeds, wheat, lentils, canola, chickpeas and other produce meets the highest standards of quality and sustainability. Our commitment to excellence has made us a preferred partner for buyers across Africa, Asia, the Middle East, Europe, and beyond.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        Expanded(
                          child: _MissionVisionCard(
                            title: 'Our Mission',
                            content:
                                'To connect the world with Nigeria & Cameroon\'s finest agricultural products while building sustainable relationships with farmers and buyers globally.',
                            isPrimary: false,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _MissionVisionCard(
                            title: 'Our Vision',
                            content:
                                'To be the most trusted bridge between Nigeria & Cameroon agriculture and global markets, known for quality, reliability, and ethical trade practices.',
                            isPrimary: false,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 252, 227, 227),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: const Text(
                                  '"Agriculture is Our Family Culture"',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontStyle: FontStyle.italic,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Rooted in trust, tradition, and strong ties with Nigeria growers, we bring authenticity and care to every shipment.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              color: Colors.black,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 60),
              // Worked on
              Expanded(
                flex: 1,
                child: Container(
                  height: 600,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/wheat.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.landscape,
                            size: 100,
                            color: Colors.grey[500],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileAboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SelectionArea(
        child: Container(
          color: Color.fromARGB(255, 209, 234, 250),
          padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
          child: Column(
            children: [
              Text(
                'Building Bridges Between\nNigeria/Cameroon and the World',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 30),
              // Worked on
              Container(
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/wheat.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.landscape,
                          size: 80,
                          color: Colors.grey[500],
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),
              Text(
                'At Nelismeka, we pride ourselves on being a leading exporter of premium Nigerian & Cameroon agricultural products. With years of experience in international trade and agriculture, our team understands the unique demands and opportunities of global markets, ensuring that our honey, beeswax, cashew nuts, sesame seeds, annatto seeds, wheat, lentils, canola, chickpeas and other produce consistently meet the highest standards of quality and reliability.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'We work directly with trusted Nigerian & Cameroon farmers and beekeepers to ensure that every batch of honey, beeswax, cashew nuts, sesame seeds, annatto seeds, wheat, lentils, canola, chickpeas and other produce meets the highest standards of quality and sustainability. Our commitment to excellence has made us a preferred partner for buyers across Africa, Asia, the Middle East, Europe, and beyond.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 30),
              _MissionVisionCard(
                title: 'Our Mission',
                content:
                    'To connect the world with Nigeria & Cameroon\'s finest agricultural products while building sustainable relationships with farmers and buyers globally.',
                isPrimary: false,
              ),
              const SizedBox(height: 20),
              _MissionVisionCard(
                title: 'Our Vision',
                content:
                    'To be the most trusted bridge between Nigeria & Cameroon agriculture and global markets, known for quality, reliability, and ethical trade practices.',
                isPrimary: false,
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 252, 227, 227),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: const Text(
                            '"Agriculture is Our Family Culture"',
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 20,
                              fontStyle: FontStyle.italic,
                              color: Colors.black,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Rooted in trust, tradition, and strong ties with Nigeria growers, we bring authenticity and care to every shipment.',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                        fontWeight: FontWeight.w300,
                      ),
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

class _MissionVisionCard extends StatelessWidget {
  final String title;
  final String content;
  final bool isPrimary;

  const _MissionVisionCard({
    required this.title,
    required this.content,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: isPrimary
            ? const Color.fromARGB(255, 234, 248, 251)
            : const Color.fromARGB(255, 234, 248, 251),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isPrimary ? Colors.white : const Color(0xFF3498DB),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              color: isPrimary ? Colors.white.withOpacity(0.9) : Colors.black,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
