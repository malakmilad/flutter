import 'package:flutter/material.dart';
import 'package:newsapp/models/article_model.dart';
import 'package:newsapp/widgets/news_details.dart';

class NewWidgetView extends StatelessWidget {
  final List<ArticleModel> articles;
  const NewWidgetView({super.key, required this.articles});
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        childCount: articles.length,
        (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: NewsDetails(
              articleModel: articles[index],
            ),
          );
        },
      ),
    );
  }
}
