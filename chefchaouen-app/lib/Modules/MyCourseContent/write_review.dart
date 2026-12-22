import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class WriteCommentScreen extends StatelessWidget {
  int rateValue = 5;
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var reviewController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              getLang(context).write_your_review,
            ),
            centerTitle: true,
            leading: backScreen(
              context: context,
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    RatingBar.builder(
                      itemSize: 18.0,
                      initialRating: 5,
                      minRating: 1,
                      itemCount: 5,
                      direction: Axis.horizontal,
                      itemPadding:
                          const EdgeInsets.symmetric(horizontal: 5.0),
                      itemBuilder: (context, index) {
                        switch (index) {
                          case 0:
                            return const Icon(
                              Icons.sentiment_very_dissatisfied,
                              color: Colors.red,
                            );
                          case 1:
                            return const Icon(
                              Icons.sentiment_dissatisfied,
                              color: Colors.redAccent,
                            );
                          case 2:
                            return const Icon(
                              Icons.sentiment_neutral,
                              color: Colors.amber,
                            );
                          case 3:
                            return const Icon(
                              Icons.sentiment_satisfied,
                              color: Colors.lightGreen,
                            );
                          case 4:
                            return const Icon(
                              Icons.sentiment_very_satisfied,
                              color: Colors.green,
                            );
                          default:
                            return Container();
                        }
                      },
                      onRatingUpdate: (rating) {
                        rateValue = rating.toInt();
                        debugPrint(rateValue.toString());
                      },
                      updateOnDrag: true,
                    ),
                    const SizedBox(
                      height: 25.0,
                    ),
                    defaultFormField(
                      cubit: cubit,
                      controller: reviewController,
                      type: TextInputType.text,
                      validateMsg: getLang(context).review_error,
                      label: getLang(context).review,
                    ),
                    const SizedBox(
                      height: 25.0,
                    ),
                    defaultButton(
                      cubit: cubit,
                      function: () {
                        if (formKey.currentState!.validate()) {
                          reviewController.clear();
                        }
                      },
                      text: getLang(context).submit,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
