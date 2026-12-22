import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/post/post_details_screen.dart';
import 'package:flutter_api_wordpress/services/post/cubit/post_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});
  static String name = 'PostsScreen';
  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => PostCubit()..getALLPosts(),
      child: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = PostCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: const Text('Posts'),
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
                    shrinkWrap: true,
                    itemCount: cubit.postModels?.posts.length ?? 0,
                    itemBuilder: (context, index) {
                      var post = cubit.postModels!.posts[index];
                      var imageUrl = post.embedded.wpFeaturedmedia[0].sourceUrl;
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PostDetailsScreen(post: post),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 25, vertical: 25),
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
                              Text(
                                  'Date: ${post.date!.year}/${post.date!.month}/${post.date!.day}'),
                              const SizedBox(
                                height: 16,
                              ),
                              Text('${post.content}'),
                              const SizedBox(
                                height: 16,
                              ),
                              Text('${post.location}')
                            ],
                          ),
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
