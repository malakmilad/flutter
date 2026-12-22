import 'package:dio/dio.dart';
import 'package:niceadminapi/models/Post_Model.dart';

class PostService {
  final Dio dio;
  PostService(this.dio);
  Future<List<PostModel>> getPosts({required String category}) async {
    try {
      final postsResponse = await dio.get(
          'https://malak.beyond-creation.net/NiceAdminApi/api/post?category=$category');
      Map<String, dynamic> postData = postsResponse.data;
      // print(postData['posts']);
      List<dynamic> posts = postData['posts'];
      for (var post in posts) {
        PostModel postModel = PostModel.fromjson(post);
        postList.add(postModel);
      }
      return postList;
    } catch (e) {
      return [];
    }
  }
}
