import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchScreen extends StatelessWidget {
  var searchController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(
            leading: backScreen(context: context),
            title: Text(
              getLang(context).search,
            ),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(
                10.0,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    defaultFormField(
                      cubit: cubit,
                      controller: searchController,
                      type: TextInputType.text,
                      validateMsg: getLang(context).search_error,
                      label: getLang(context).search,
                      suffix: Icons.search,
                      suffixPressed: () {},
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
