import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../Share/app_routes.dart';
import '../../../Share/colors.dart';
import '../../../share/local_storage.dart';
import '../../account/ui/login_signup/login_signup_screen.dart';


AppBar AiAppBar(BuildContext context) {

  final GlobalKey _menuKey = GlobalKey(); // Add this outside the widget tree
  return AppBar(
    automaticallyImplyLeading: false,
    title: Padding(
      padding: const EdgeInsets.only(left: 3),
      child: Image.asset(
        "assets/images/logo/finz_gradient_splash_logo.png",
        height: 22,
      ),
    ),
    centerTitle: false,
    backgroundColor: AppColors.scaffoldBackground,
    elevation: 0,
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 15.0),
        child: GestureDetector(
          key: _menuKey, // Assign the key here
          onTap: () async {
            final RenderBox renderBox = _menuKey.currentContext!.findRenderObject() as RenderBox;
            final Offset position = renderBox.localToGlobal(Offset.zero);
            final Size size = renderBox.size;

            showLogoutMenu(
              context: context,
              position: Offset(position.dx, position.dy + size.height),
            );
          },
          child: CircleAvatar(
            radius: 25,
            backgroundColor: const Color(0xFF343237),
            backgroundImage: null,
            child: Text(
              'BK',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

enum MenuOption { logout }

Future<void> showLogoutMenu({
  required BuildContext context,
  required Offset position,
}) async {
  final selected = await showMenu<MenuOption>(
    context: context,
    position: RelativeRect.fromLTRB(
      position.dx,
      position.dy,
      30,
      position.dy,
    ),
    color: const Color(0xFF1E1E1E),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    items: [
      PopupMenuItem(
        value: MenuOption.logout,
        child: _buildMenuItem(CupertinoIcons.power, 'Logout'),
      ),
    ],
  );

  if (selected != null) {
    if (selected == MenuOption.logout) {
      final box = await Hive.openBox('authBox');
      await box.clear();
      LocalStorage.deleteAllHiveAndSecureStorage();
      AppRoutes(context).push(LoginSignupScreen());
    }
  }
}

Widget _buildMenuItem(IconData icon, String label) {
  return ListTile(
    leading: Icon(icon, color: Colors.white),
    title: Text(label, style: const TextStyle(color: Colors.white)),
    contentPadding: EdgeInsets.zero,
  );
}



