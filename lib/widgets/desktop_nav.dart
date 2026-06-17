import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/site_logo.dart';

class DesktopHeaderWidget extends StatelessWidget {
  const DesktopHeaderWidget({super.key, required this.onNavMenuTap});

  final Function(int) onNavMenuTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 60.0),
      child: SizedBox(
        height: 96,
        width: double.maxFinite,
        child: Row(
          children: [
            // Logo
            SiteLogo(onTap: () {}),

            Spacer(),
            for (int i = 0; i < headerList.length; i++)
              Padding(
                padding: const EdgeInsets.only(right: 32.0),
                child: TextButton(
                  onPressed: () {
                    onNavMenuTap(i);
                  },
                  child: Text(
                    headerList[i],
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

List<String> headerList = ['Home', 'Projects', 'About', 'Connect'];

List<IconData> headerIcon = [
  Icons.home,
  Icons.work,
  Icons.person,
  Icons.connect_without_contact,
];

final List<Widget> pages = const [
  // the ListView part you already have
  // ProjectPage(),
  // AboutPage(),
  // ConnectPage(),
];
