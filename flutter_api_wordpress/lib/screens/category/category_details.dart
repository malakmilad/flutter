import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/services/post/cubit/post_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryDetails extends StatelessWidget {
  const CategoryDetails({
    super.key,
    required this.href,
  });
  final String? href;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>
          PostCubit()..getAllPostsPerCategory(href: href),
      child: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = PostCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: const Text('Category Details'),
            ),
            body: state is PostLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Colors.red,
                      backgroundColor: Colors.black,
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: cubit.postModels?.posts.length ?? 0,
                    itemBuilder: (context, index) {
                      var post = cubit.postModels!.posts[index];
                      var imageUrl = post.embedded.wpFeaturedmedia[0].sourceUrl;
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 25,
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: 300,
                              height: 200,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Center(child: Text('${post.title}')),
                            const SizedBox(
                              height: 16,
                            ),
                            Text('${post.content}'),
                            const SizedBox(
                              height: 16,
                            ),
                            Text(
                                '${post.date!.year}/${post.date!.month}/${post.date!.day}'),
                            const SizedBox(
                              height: 16,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
