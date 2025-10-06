import 'package:flutter/material.dart';
import '../enums.dart';
import '../utils.dart';
import 'custom_app_bar.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    Key? key,
    required this.body,
    this.appBar = const CustomAppBar(),
    this.bottomNavigationBar,
    this.backgroundColor,
    this.padding,
    this.showConnectionTimeout = true,
    this.floatingActionButton,
  }) : super(key: key);
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final bool showConnectionTimeout;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return /*showConnectionTimeout
        ? ConnectionTimeoutPannelWidget(
            body: _buildBody(),
          )
        :*/ _buildBody();
  }

  Scaffold _buildBody() {
    return Scaffold(
      // resizeToAvoidBottomInset: true,
      backgroundColor: backgroundColor,
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      body: Stack(
        children: [
          Padding(
            padding: padding ?? AppUtils.getScreenPadding(),
            child: body,
          ),
          /*const CustomAlertMessageWidget(
            alertType: AlertType.internetConnection,
          ),*/
          //Text("Fix it")
        ],
      ),
    );
  }
}
