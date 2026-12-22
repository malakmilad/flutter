import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:niceadminapi/models/Post_Model.dart';
import 'package:niceadminapi/services/Post_Service.dart';
import 'package:niceadminapi/widgets/Post_List_View.dart';

class PostBuilder extends StatefulWidget {
  const PostBuilder({super.key, required this.category});
  final String category;
  @override
  State<PostBuilder> createState() => _PostBuilderState();
}

class _PostBuilderState extends State<PostBuilder> {
  var future;
  @override
  void initState() {
    super.initState();
    future = PostService(Dio()).getPosts(category: widget.category);
  }

  Widget build(BuildContext context) {
    return FutureBuilder<List<PostModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return PostListView(posts: snapshot.data!);
        } else if (snapshot.hasError) {
          return const SliverToBoxAdapter(
            child: Text('oops  was an error, try later'),
          );
        } else {
          return const SliverToBoxAdapter(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}
