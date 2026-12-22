import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/models/services/paypalService.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class PaypalPaymentScreen extends StatefulWidget {
  const PaypalPaymentScreen({super.key});

  @override
  State<PaypalPaymentScreen> createState() => _PaypalPaymentScreenState();
}

class _PaypalPaymentScreenState extends State<PaypalPaymentScreen> {
  late InAppWebViewController? inAppWebViewController;
  double _progress = 0;
  String? checkoutURL;
  String? executeURL;
  String? accessToken;
  PaypalService? paypalService;
  void iniState() {
    super.initState();
    paypalService = PaypalService();
    Future.delayed(Duration.zero, () async {
      try {
        accessToken = await paypalService!.getAccessToken();
        final transaction = paypalService!.getOrderParams(context);
        final res =
            await paypalService!.createPaypalPayment(transaction, accessToken);
        if (res != null) {
          setState(() {
            checkoutURL = res["approvalUrl"];
            executeURL = res["executeUrl"];
          });
        }
      } catch (e) {
        print('Exception: ' + e.toString());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (checkoutURL != null) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("paypal payment screen"),
        ),
        body: Stack(
          children: [
            InAppWebView(
              initialUrlRequest: URLRequest(
                url: Uri.parse('$checkoutURL'),
              ),
              onLoadStart: (InAppWebViewController controller, url) async {
                if (url.toString().contains(paypalService!.returnURL)) {
                  final uri = Uri.parse('$url');
                  final payerId = uri.queryParameters["PayerID"];
                  if (payerId != null) {
                    await paypalService!
                        .excutePayment(executeURL, payerId, accessToken)
                        .then((id) {
                      print(id);
                      Navigator.of(context).pop();
                    });
                  } else {
                    Navigator.of(context).pop();
                  }
                  Navigator.of(context).pop();
                }
                if (url.toString().contains(paypalService!.cancelURL)) {
                  Navigator.of(context).pop();
                }
              },
              onWebViewCreated: (InAppWebViewController controller) {
                inAppWebViewController = controller;
              },
              onProgressChanged:
                  (InAppWebViewController controller, int progress) {
                setState(() {
                  _progress = progress / 100;
                });
              },
            ),
            _progress < 1
                ? SizedBox(
                    height: 3,
                    child: LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.red,
                    ),
                  )
                : const SizedBox()
          ],
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("paypal payment screen"),
        ),
        body: const Center(
          child: SizedBox(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
  }
}
