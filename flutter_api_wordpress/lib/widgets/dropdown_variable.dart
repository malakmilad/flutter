import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/varibles/variable.dart';

class DropDown extends StatefulWidget {
  const DropDown({
    super.key,
    // required this.productId,
    // required this.onChange,
    // required this.optionValue,
  });
  // final int? productId;
  // final Function() onChange;
  // final String? optionValue;
  static String name = 'dddd';
  @override
  State<DropDown> createState() => _DropDownState();
}

class _DropDownState extends State<DropDown> {
  final Dio dio = Dio();
  Future<List<VariableProduct>> getVariable() async {
    String username = Consumer_key;
    String password = Consumer_secret;
    int? productId = 92;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    try {
      final response =
          await dio.get('$apiUrl$Json$PRODUCT$productId$Variation');
      final body = response.data as List;
      if (response.statusCode == 200) {
        // return body.map((e) {
        //   final map = e as Map<String, dynamic>;
        //   return VariableProduct(
        //     id: map['id'],
        //     sku: map['sku'],
        //     price: map['price'],
        //     regularPrice: map['regular_price'],
        //     salePrice: map['sale_price'],
        //     attributes: map['attributes'],
        //   );
        // }).toList();
      }
    } on SocketException {
      throw Exception("Network Connectivity Error");
    }
    throw Exception("Fetch Data Error");
  }

  var selectedValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FutureBuilder<List<VariableProduct>>(
              future: getVariable(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return SizedBox(
                    width: 130,
                    child: DropdownButton(
                        value: selectedValue,
                        dropdownColor: Colors.blue[100],
                        isExpanded: true,
                        hint: const Text("Select A Color"),
                        items: snapshot.data!.map((e) {
                          return DropdownMenuItem(
                            value: e.id.toString(),
                            child: Text('${0}'),
                          );
                        }).toList(), // Change this to toList()
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value;
                          });
                        }),
                  );
                } else if (snapshot.hasError) {
                  // Add this block for error handling
                  return Text("Error: ${snapshot.error}");
                } else {
                  return const CircularProgressIndicator();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
