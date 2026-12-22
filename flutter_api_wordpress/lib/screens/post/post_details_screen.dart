import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/models/post/post_model.dart';
import 'package:flutter_api_wordpress/services/post/cubit/post_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostDetailsScreen extends StatelessWidget {
  const PostDetailsScreen({
    Key? key,
    required this.post,
  }) : super(key: key);

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCubit(),
      child: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {},
        builder: (context, state) {
          return state is PostLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Colors.red,
                    backgroundColor: Colors.black,
                  ),
                )
              : Scaffold(
                  appBar: AppBar(
                    title: const Text('Post Details'),
                  ),
                  body: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 300,
                          height: 200,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              post.embedded.wpFeaturedmedia.isNotEmpty
                                  ? post.embedded.wpFeaturedmedia[0].sourceUrl
                                  : 'https://via.placeholder.com/300', // Placeholder image URL if no featured media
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
                          'Date: ${post.date!.year}/${post.date!.month}/${post.date!.day}',
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text('${post.content}')
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
