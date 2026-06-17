import 'package:flutter/material.dart';
import 'package:nelismeka/widgets/desktop_nav.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key, required this.onNavItemTap});

  final Function(int) onNavItemTap;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.only(left: 30.0),
        child: ListView(
          children: [
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20, top: 20, right: 20),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close),
                ),
              ),
            ),
            for (int i = 0; i < headerIcon.length; i++)
              ListTile(
                titleTextStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                onTap: () {
                  onNavItemTap(i);
                },
                leading: Icon(headerIcon[i]),
                title: Text(headerList[i]),
              ),
          ],
        ),
      ),
    );
  }
}
