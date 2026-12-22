import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/woocommerce/product/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
  static ProductCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  ProductsModel? productsModel;
  List<ProductModel> filteredProducts = [];
  final Dio dio = Dio();
  Future<List<ProductModel>> getAllProduct({
    required int? page,
    required int? per_page,
    required String? search,
    String? order = "desc",
    int? category,
  }) async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    emit(ProductLoading());
    try {
      final Map<String, dynamic> queryParams = {
        'page': page,
        'per_page': per_page,
        'search': search,
        'category': category ?? '',
        'order': order,
      };
      final response = await dio.get(
        '$apiUrl$PRODUCT_WOOCOMMERCE',
        queryParameters: queryParams,
      );
      if (response.statusCode == 200) {
        productsModel = ProductsModel.fromArray(response.data);
        // emit(ProductLoaded());
        return productsModel!.products;
      } else {
        throw Exception('failed to load product');
      }
    } on DioException catch (e) {
      print('Error: $e');
      emit(ProductError());
      return Future.error('Failed to load product: $e');
    } catch (e) {
      print('Error: $e');
      return Future.error('Failed to load product: $e');
    }
  }

  // Future<void> loadProducts({
  //   required int? page,
  //   required int? perPage,
  //   required String? search,
  //   String? order = "desc",
  // }) async {
  //   emit(ProductLoading());
  //   try {
  //     ProductsModel products = await getAllProduct(
  //       page: page,
  //       per_page: perPage,
  //       search: search,
  //       order: order,
  //     );
  //     emit(ProductLoaded());
  //   } catch (e) {
  //     emit(ProductError());
  //   }
  // }

  void filterProducts(String query) {
    if (productsModel != null) {
      if (query.isEmpty) {
        filteredProducts = productsModel!.products;
      } else {
        filteredProducts = productsModel!.products
            .where((product) =>
                product.name!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
      emit(ProductFilteredState(filteredProducts));
    }
  }
}
