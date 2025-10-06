import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../Share/app_routes.dart';

class QuickBooksWebView extends StatefulWidget {
  const QuickBooksWebView({super.key});

  @override
  State<QuickBooksWebView> createState() => _QuickBooksWebViewState();
}

class _QuickBooksWebViewState extends State<QuickBooksWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..loadRequest(
            Uri.parse(
              "https://accounts.intuit.com/app/sign-in?app_group=QBO&asset_alias=Intuit.devx.appsdotcomreverseproxy&redirect_uri=https%3A%2F%2Fappcenter.intuit.com%2Fapp%2Fconnect%2Foauth2%3Fclient_id%3DABmDeZinE9RnyVRTmjorqqP9ksoG2hI38H53Qsda9zGqemNqsj%26response_type%3Dcode%26scope%3Dcom.intuit.quickbooks.accounting%26redirect_uri%3Dhttp%253A%252F%252Fapi.finzcard.com%252Fdev%252Fauth%252Fqbo%252Fcallback%26state%3DBBk7bQsOQ0QYDSiHM4suxNTkBMr1&single_sign_on=false&partner_uid_button=google&appfabric=true",
            ),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(''),
        backgroundColor: Colors.white,
        leading: SizedBox(),
        actions: [IconButton(onPressed: () {
          AppRoutes(context).pop();
        }, icon: Padding(
          padding: const EdgeInsets.only(right: 15),
          child: Icon(Icons.close),
        ))],
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
