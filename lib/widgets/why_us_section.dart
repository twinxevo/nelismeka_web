import 'package:flutter/material.dart';

class WhyUsSection extends StatelessWidget {
  const WhyUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Color.fromARGB(255, 209, 234, 250),
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 60),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Why Nelismeka',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Why Choose Nelismeka?',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 600,
                child: Text(
                  'Your trusted partner for premium Nigerian & Cameroon export produce',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 60),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 1200) {
                    return _FeatureGrid(crossAxisCount: 4);
                  } else if (constraints.maxWidth > 800) {
                    return _FeatureGrid(crossAxisCount: 3);
                  } else {
                    return _FeatureGrid(crossAxisCount: 1);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  final int crossAxisCount;

  const _FeatureGrid({required this.crossAxisCount});

  @override
  Widget build(BuildContext context) {
    final features = [
      Feature(
        title: 'Trusted Nigerian Quality',
        description:
            'We source and export only premium-grade Nigerian & Cameroon agricultural products that meet the highest international standards for quality, safety, and consistency.',
        icon: Icons.verified,
      ),
      Feature(
        title: 'Direct from Farm to Port',
        description:
            'Our strong network of Nigerian farmers and beekeepers, combined with modern logistics, ensures that our produce are delivered fresh and of the highest quality, efficiently reaching your port.',
        icon: Icons.agriculture,
      ),
      Feature(
        title: 'Transparent & Reliable Trade',
        description:
            'We believe in honesty, transparency, and fair pricing. Our streamlined processes and real-time shipment tracking give you peace of mind.',
        icon: Icons.security,
      ),
      Feature(
        title: 'Global Expertise, Local Care',
        description:
            'Operating from Nigerian with partnerships across Africa and beyond, we combine global market knowledge with personalized service.',
        icon: Icons.public,
      ),
      Feature(
        title: 'Sustainability & Responsibility',
        description:
            'We care for our planet and support responsible sourcing. Our practices minimize waste and promote sustainable agricultural methods.',
        icon: Icons.eco,
      ),
      Feature(
        title: 'Long-term Partnerships',
        description:
            'We build lasting relationships with our clients, focusing on mutual growth and sustainable trade practices that benefit everyone involved.',
        icon: Icons.people,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 30,
        mainAxisSpacing: 30,
        childAspectRatio: 0.9,
      ),
      itemCount: features.length,
      itemBuilder: (context, index) {
        return FeatureCard(feature: features[index]);
      },
    );
  }
}

class FeatureCard extends StatelessWidget {
  final Feature feature;

  const FeatureCard({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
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
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFF3498DB).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(feature.icon, color: const Color(0xFF3498DB), size: 30),
          ),
          const SizedBox(height: 20),
          Text(
            feature.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Text(
              feature.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Feature {
  final String title;
  final String description;
  final IconData icon;

  Feature({required this.title, required this.description, required this.icon});
}
