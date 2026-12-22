import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/woocommerce/category/category_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());
  static CategoryCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  CategoriesModel? categoriesModel;
  final Dio dio = Dio();
  Future<void> getAllCategories() async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    emit(CategoryLoading());
    try {
      final response = await dio.get(apiUrl + CATEGORY_WOOCOMMERCE);
      if (response.statusCode == 200) {
        categoriesModel = CategoriesModel.fromArray(response.data);
        emit(CategoryLoaded());
      } else {
        throw Exception('failed to load categories');
      }
    } on DioException catch (e) {
      print('Error: $e');
      emit(CategoryError());
    } catch (e) {
      print('Error: $e');
    }
  }
}
