import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_api_wordpress/screens/checkout/checkpoints.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:provider/provider.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key, required this.text});
  final String? text;
  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  int currentPage = 0;
  bool showBackButton = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: ProgressHUD(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // CheckPoints(),
              const Divider(
                color: Colors.grey,
              ),
              Container(
                padding: EdgeInsets.all(16.0),
                child: Text('${widget.text}'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget? _buildAppBar() {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.redAccent,
      automaticallyImplyLeading: showBackButton,
      title: const Text(
        "check out",
        style: TextStyle(color: Colors.white),
      ),
      actions: [],
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
