import 'package:dio/dio.dart';
import 'package:newsapp/models/article_model.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);
  Future<List<ArticleModel>> getNews({required String category}) async {
    try {
      final response = await dio.get(
          'https://newsapi.org/v2/top-headlines?country=us&apiKey=4444d26936f04b0fbf128982d79bf03a&category=$category');
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData['articles'];
      List<ArticleModel> articleList = [];
      for (var article in articles) {
        ArticleModel articleModel = ArticleModel.fromjson(article
            // source: Source(
            //   id: article['source']['id'] ?? '',
            //   name: article['source']['name'] ?? '',
            // ),
            // image: article['urlToImage'] ?? '',
            // title: article['title'] ?? '',
            // subtitle: article['description'] ?? '',
            );
        articleList.add(articleModel);
      }
      return articleList;
    } catch (e) {
      //
      return [];
    }
  }
}
