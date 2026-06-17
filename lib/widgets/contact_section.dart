import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _companyController = TextEditingController();
  final _messageController = TextEditingController();

  bool _sending = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _sending = true);

    final url = Uri.parse("https://api.web3forms.com/submit");

    final response = await http.post(
      url,
      body: {
        "access_key": "bf6cf371-2655-41d1-ba74-97218a8e777b",
        "subject": "New Message from Nelismeka Website",
        "name": _nameController.text,
        "email": _emailController.text,
        "company": _companyController.text,
        "message": _messageController.text,
      },
    );

    setState(() => _sending = false);

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Message sent successfully'),
          backgroundColor: Colors.green,
        ),
      );

      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _companyController.clear();
      _messageController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: double.infinity,
          color: Color.fromARGB(255, 209, 234, 250),
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE74C3C),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Get In Touch',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Contact Us',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 600,
                child: Text(
                  'Ready to start trading? Get in touch with our team for quotes, inquiries, or partnerships',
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
                    return _DesktopContactLayout(
                      formKey: _formKey,
                      nameController: _nameController,
                      emailController: _emailController,
                      companyController: _companyController,
                      messageController: _messageController,
                      onSubmitForm: _submitForm,
                      sending: _sending,
                    );
                  } else {
                    return _MobileContactLayout(
                      formKey: _formKey,
                      nameController: _nameController,
                      emailController: _emailController,
                      companyController: _companyController,
                      messageController: _messageController,
                      onSubmitForm: _submitForm,
                      sending: _sending,
                    );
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

class _DesktopContactLayout extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController companyController;
  final TextEditingController messageController;
  final VoidCallback onSubmitForm;
  final bool sending;

  const _DesktopContactLayout({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.companyController,
    required this.messageController,
    required this.onSubmitForm,
    required this.sending,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _ContactForm(
            formKey: formKey,
            nameController: nameController,
            emailController: emailController,
            companyController: companyController,
            messageController: messageController,
            onSubmitForm: onSubmitForm,
            sending: sending,
          ),
        ),
        const SizedBox(width: 60),
        const Expanded(
          flex: 2,
          child: Column(
            children: [
              CompanyInfoCard(),
              SizedBox(height: 30),
              BusinessHoursCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class _MobileContactLayout extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController companyController;
  final TextEditingController messageController;
  final VoidCallback onSubmitForm;
  final bool sending;

  const _MobileContactLayout({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.companyController,
    required this.messageController,
    required this.onSubmitForm,
    required this.sending,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ContactForm(
          formKey: formKey,
          nameController: nameController,
          emailController: emailController,
          companyController: companyController,
          messageController: messageController,
          onSubmitForm: onSubmitForm,
          sending: sending,
        ),
        const SizedBox(height: 40),
        const CompanyInfoCard(),
        const SizedBox(height: 30),
        const BusinessHoursCard(),
      ],
    );
  }
}

class _ContactForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController companyController;
  final TextEditingController messageController;
  final VoidCallback onSubmitForm;
  final bool sending;

  const _ContactForm({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.companyController,
    required this.messageController,
    required this.onSubmitForm,
    required this.sending,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel('Full Name *'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: nameController,
            hintText: 'Your name',
            validator: (v) => v!.isEmpty ? 'Please enter your name' : null,
          ),
          const SizedBox(height: 20),
          _buildLabel('Email Address *'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: emailController,
            hintText: 'username@example.com',
            validator: (v) {
              if (v == null || v.isEmpty) return 'Please enter your email';
              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(v)) {
                return 'Enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          _buildLabel('Company Name'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: companyController,
            hintText: 'Your Company',
          ),
          const SizedBox(height: 20),
          _buildLabel('Message *'),
          const SizedBox(height: 8),
          _buildTextArea(
            controller: messageController,
            hintText: 'Tell us about your requirements and request...',
            validator: (v) => v!.isEmpty ? 'Please enter your message' : null,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: sending ? null : onSubmitForm,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3498DB),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: sending
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Send Message', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xFF2C3E50),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildTextArea({
    required TextEditingController controller,
    required String hintText,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: controller,
        maxLines: 5,
        validator: validator,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        ),
      ),
    );
  }
}

class CompanyInfoCard extends StatelessWidget {
  const CompanyInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF8E44AD), Color(0xFFE74C3C)],
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 0,
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nelismeka Investment Ltd',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            _buildInfoItem(
              icon: Icons.location_on,
              title: 'Based in Nigeria',
              subtitle:
                  'No. 6, Nwaezekweka Awada Obosi, Onitsha Anambra State.\nServing global markets across Africa and beyond',
            ),
            const SizedBox(height: 16),
            _buildInfoItem(
              icon: Icons.email,
              title: 'info@nelismeka.com',
              subtitle: null,
            ),
            const SizedBox(height: 16),
            _buildInfoItem(
              icon: Icons.phone,
              title: '+234 (0) 807 648 9311, +234 (0) 803 603 3885',
              subtitle: null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    String? subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class BusinessHoursCard extends StatelessWidget {
  const BusinessHoursCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Business Hours',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 20),
          _buildHoursItem('Monday - Friday', '9:00 AM - 6:00 PM WAT'),
          const SizedBox(height: 12),
          _buildHoursItem('Saturday', '10:00 AM - 4:00 PM WAT'),
          const SizedBox(height: 12),
          _buildHoursItem('Sunday', 'Closed'),
        ],
      ),
    );
  }

  Widget _buildHoursItem(String day, String hours) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            day,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          hours,
          style: TextStyle(
            fontSize: 14,
            color: hours == 'Closed'
                ? const Color(0xFFE74C3C)
                : Colors.grey[600],
          ),
        ),
      ],
    );
  }
}

// class BusinessHoursCard extends StatelessWidget {
//   const BusinessHoursCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       //width: 500,
//       width: double.infinity,
//       padding: const EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 30),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 0,
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Business Hours',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF2C3E50),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 _buildHoursItem('Monday - Friday', '9:00 AM - 6:00 PM WAT'),
//                 const SizedBox(height: 12),
//                 _buildHoursItem('Saturday ', '10:00 AM - 4:00 PM WAT'),
//                 const SizedBox(height: 12),
//                 _buildHoursItem('Sunday ', 'Closed'),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHoursItem(String day, String hours) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           day,
//           style: TextStyle(
//             fontSize: 14,
//             color: Colors.grey[700],
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         Text(
//           hours,
//           style: TextStyle(
//             fontSize: 14,
//             color: hours == 'Closed'
//                 ? const Color(0xFFE74C3C)
//                 : Colors.grey[600],
//           ),
//         ),
//       ],
//     );
//   }
// }
