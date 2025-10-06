import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? backIconTap;
  final VoidCallback? actionTap;
  final String actionText;
  final bool showBackButton;
  const CustomAppBar({
    this.backIconTap,
    this.showBackButton = true,
    Key? key,
    this.actionTap,
    this.actionText = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 76.0,
      elevation: 0.0,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      automaticallyImplyLeading: showBackButton,
      actions: [
        InkWell(
          onTap: actionTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: Center(
              child: Text(
                actionText,
              ),
            ),
          ),
        ),
      ],
      leading: showBackButton
          ? InkWell(
              onTap: () => Navigator.pop(context),
              child: const SizedBox(
                width: 12.0,
                height: 40.0,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                    Text(
                      'Back',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
