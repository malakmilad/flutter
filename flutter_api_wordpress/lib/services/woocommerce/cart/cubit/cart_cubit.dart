import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/cart/cart_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  static CartCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  CartItem? cartItem;
  double totalSalePrice = 0;
  final Dio dio = Dio();
  Future<void> addToCart({
    required int? userId,
    required List<Map<String, dynamic>> products,
  }) async {
    emit(CartLoading());
    try {
      final data = {
        'user_id': userId,
        'products': products,
      };
      final response = await dio.post(
        apiUrl + AddToCart,
        data: data,
      );
      if (response.statusCode == 200) {
        cartItem = CartItem.fromJson(response.data);
        emit(CartLoaded());
      } else {
        throw Exception('failed to load categories');
      }
    } on DioException catch (e) {
      print('Error: $e');
      emit(CartError());
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> getCartItems({
    required int? userId,
  }) async {
    emit(CartLoading());
    try {
      final response = await dio.get(
        '$apiUrl$Cart?user_id=$userId',
      );
      if (response.statusCode == 200) {
        cartItem = CartItem.fromJson(response.data);
        emit(CartLoaded());
      } else {
        throw Exception('failed');
      }
    } on DioException catch (e) {
      print('Error:$e');
      emit(CartError());
    } catch (e) {
      print('Error:$e');
    }
  }

  void calculateTotalSalePrice() {
    if (cartItem != null && cartItem!.data.isNotEmpty) {
      for (Datum item in cartItem!.data) {
        totalSalePrice += double.parse(item.productSalePrice ?? '0.0') * 1;
        //item.qty!;
      }
    } else {
      totalSalePrice = 0;
    }
  }

  void updateCart() {}
  void updateQty({
    required int? userId,
    required int? quantity,
  }) {}
  void remove({
    required int? productId,
  }) {
    if (cartItem != null && cartItem!.data != null) {
      cartItem!.data.removeWhere(
        (product) => product.productId == productId,
      );
      emit(CartLoaded());
    }
  }
}
