import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/varibles/variable.dart';

final Dio dio = Dio();
Variables? variables;
Set<String> uniqueColorOptions = {};
Set<String> uniqueSizeOptions = {};
List<VariableProduct> filteredProducts = [];

Future<List<VariableProduct>> getVariable({
  required int? productId,
}) async {
  String username = Consumer_key;
  String password = Consumer_secret;
  String basicAuth =
      'Basic ' + base64.encode(utf8.encode('$username:$password'));
  dio.options.headers['Authorization'] = basicAuth;

  try {
    final response = await dio.get('$apiUrl$Json$PRODUCT$productId$Variation');

    if (response.statusCode == 200) {
      variables = Variables.fromArray(response.data);

      return variables!.variables;
    } else {
      throw Exception('Failed to load variable products');
    }
  } catch (e) {
    throw Exception('Error in API request: $e');
  }
}

List<String> getUniqueColorOptions() {
  try {
    if (variables != null) {
      variables!.variables.forEach((variableProduct) {
        variableProduct.attributes.forEach((attribute) {
          if (attribute.name == 'color') {
            uniqueColorOptions.add(attribute.option ?? '');
          }
        });
      });
    } else {
      print('No data available. Call getVariable first.');
    }
  } catch (e) {
    print('Error: $e');
  }
  return uniqueColorOptions.toList();
}

List<String> getUniqueSizeOptions() {
  try {
    if (variables != null) {
      variables!.variables.forEach((variableProduct) {
        variableProduct.attributes.forEach((attribute) {
          if (attribute.name == 'size') {
            uniqueSizeOptions.add(attribute.option ?? '');
          }
        });
      });
    } else {
      print('No data available. Call getVariable first.');
    }
  } catch (e) {
    print('Error: $e');
  }
  return uniqueSizeOptions.toList();
}

List<VariableProduct> getFilteredProducts(
    String selectedColor, String selectedSize) {
  try {
    filteredProducts = [];
    if (variables != null) {
      variables!.variables.forEach((variableProduct) {
        bool colorMatch = false;
        bool sizeMatch = false;
        variableProduct.attributes.forEach((attribute) {
          if (attribute.name == 'color' && attribute.option == selectedColor) {
            colorMatch = true;
          }
          if (attribute.name == 'size' && attribute.option == selectedSize) {
            sizeMatch = true;
          }
        });
        if (colorMatch && sizeMatch) {
          filteredProducts.add(variableProduct);
        }
      });
    } else {
      print('No data available. Call getVariable first.');
    }
  } catch (e) {
    print('Error: $e');
  }
  return filteredProducts;
}
