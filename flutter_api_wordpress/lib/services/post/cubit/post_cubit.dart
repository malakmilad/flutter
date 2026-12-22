// post_cubit.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/post/post_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit() : super(PostInitial());

  static PostCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  PostModels? postModels;
  final Dio dio = Dio();
  Future<void> getALLPosts() async {
    emit(PostLoading());
    try {
      final response = await dio.get(apiUrl + POST);
      if (response.statusCode == 200) {
        postModels = PostModels.fromArray(response.data);
        emit(PostLoaded());
      } else {
        throw Exception('Failed to load posts');
      }
    } on DioException catch (e) {
      print('Error: $e');
      emit(PostError());
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> getAllPostsPerCategory({required String? href}) async {
    emit(PostLoading());
    try {
      final response = await dio.get('$href' + '&_embed');
      if (response.statusCode == 200) {
        postModels = PostModels.fromArray(response.data);
        emit(PostLoaded());
      } else {
        throw Exception('Failed to load posts');
      }
    } on DioException catch (e) {
      print('Error: $e');
      emit(PostError());
    } catch (e) {
      print('Error: $e');
    }
  }
}
