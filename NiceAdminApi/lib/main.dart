import 'package:flutter/material.dart';
import 'package:niceadminapi/pages/Home_Page.dart';

void main() {
  runApp(const NiceAdminApi());
}

class NiceAdminApi extends StatelessWidget {
  const NiceAdminApi({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
