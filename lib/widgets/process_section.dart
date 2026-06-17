import 'package:flutter/material.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: const Color.fromARGB(255, 209, 234, 250),
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
          child: Column(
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
                  'Our Process',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'How We Work',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 600,
                child: Text(
                  'A streamlined process ensuring quality from farm to destination',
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
                  if (constraints.maxWidth > 768) {
                    return _DesktopProcessSteps();
                  } else {
                    return _MobileProcessSteps();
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

class _DesktopProcessSteps extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ProcessStepCard(
            stepNumber: 1,
            title: 'Sourcing',
            description:
                'We connect with trusted Nigerian & Cameroon farmers and select only premium-grade commodities that meet international standards.',
            isBlue: true,
          ),
        ),
        _ConnectorLine(isBlue: true),
        Expanded(
          child: ProcessStepCard(
            stepNumber: 2,
            title: 'Quality Assurance',
            description:
                'Every batch undergoes strict quality checks, grading, and testing to ensure it meets our high standards and client specifications.',
            isBlue: false,
          ),
        ),
        _ConnectorLine(isBlue: false),
        Expanded(
          child: ProcessStepCard(
            stepNumber: 3,
            title: 'Packaging & Documentation',
            description:
                'We handle all packaging according to international export standards and prepare complete documentation for smooth customs clearance.',
            isBlue: true,
          ),
        ),
        _ConnectorLine(isBlue: true),
        Expanded(
          child: ProcessStepCard(
            stepNumber: 4,
            title: 'Shipping & Delivery',
            description:
                'We coordinate logistics and shipping, providing tracking and support until your order arrives safely at your destination port.',
            isBlue: false,
          ),
        ),
      ],
    );
  }
}

class _MobileProcessSteps extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProcessStepCard(
          stepNumber: 1,
          title: 'Sourcing',
          description:
              'We connect with trusted Nigerian & Cameroon farmers and select only premium-grade commodities that meet international standards.',
          isBlue: true,
        ),
        const SizedBox(height: 20),
        ProcessStepCard(
          stepNumber: 2,
          title: 'Quality Assurance',
          description:
              'Every batch undergoes strict quality checks, grading, and testing to ensure it meets our high standards and client specifications.',
          isBlue: false,
        ),
        const SizedBox(height: 20),
        ProcessStepCard(
          stepNumber: 3,
          title: 'Packaging & Documentation',
          description:
              'We handle all packaging according to international export standards and prepare complete documentation for smooth customs clearance.',
          isBlue: true,
        ),
        const SizedBox(height: 20),
        ProcessStepCard(
          stepNumber: 4,
          title: 'Shipping & Delivery',
          description:
              'We coordinate logistics and shipping, providing tracking and support until your order arrives safely at your destination port.',
          isBlue: false,
        ),
      ],
    );
  }
}

class _ConnectorLine extends StatelessWidget {
  final bool isBlue;

  const _ConnectorLine({required this.isBlue});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      width: 40,
      color: isBlue ? const Color(0xFF3498DB) : const Color(0xFFE74C3C),
    );
  }
}

class ProcessStepCard extends StatelessWidget {
  final int stepNumber;
  final String title;
  final String description;
  final bool isBlue;

  const ProcessStepCard({
    super.key,
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.isBlue,
  });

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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: isBlue ? const Color(0xFF3498DB) : const Color(0xFFE74C3C),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                stepNumber.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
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
