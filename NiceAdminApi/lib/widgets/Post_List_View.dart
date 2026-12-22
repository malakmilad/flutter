import 'package:flutter/material.dart';
import 'package:niceadminapi/models/Post_Model.dart';
import 'package:niceadminapi/widgets/Post_Detail.dart';

class PostListView extends StatelessWidget {
  const PostListView({super.key, required this.posts});
  final List<PostModel> posts;
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        childCount: posts.length,
        (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: PostDetail(
              postModel: posts[index],
            ),
          );
        },
      ),
    );
  }
}
