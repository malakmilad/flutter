import 'package:cached_network_image/cached_network_image.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MembersScreen extends StatelessWidget {
  String chatId;
  String chatType;
  String groupCover;
  MembersScreen({
    required this.groupCover,
    required this.chatType,
    required this.chatId,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      AppCubit.get(context).getGroupUsers(
        chatType: chatType,
        id: chatId,
      );
      return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              leading: Padding(
                padding: const EdgeInsets.all(6.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: CircleAvatar(
                    child: Container(
                      margin: const EdgeInsets.only(right: 6.0),
                      child: const Icon(Icons.arrow_back_ios),
                    ),
                  ),
                ),
              ),
            ),
            body: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: heightResponsive(
                    context,
                    2.8,
                  ),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30.0),
                      bottomRight: Radius.circular(30.0),
                    ),
                  ),
                  child: CachedNetworkImage(
                    placeholder: (context, _) => Center(
                      child: CircularProgressIndicator(),
                    ),
                    imageUrl: groupCover,
                    fit: BoxFit.contain,
                  ),
                ),
                Text(
                  getLang(context).group_members,
                  style: Theme.of(context).textTheme.headline1!.copyWith(
                        fontSize: 30.0,
                      ),
                ),
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      for(int i = 0 ; i < cubit.groupUsers.length ; ++i)
                        buildUserItem(
                          context: context,
                          userImage: cubit.groupUsers[i].userImage!,
                          userName: cubit.groupUsers[i].userName!,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  Widget buildUserItem({
    required BuildContext context,
    required String userImage,
    required String userName,
  }) =>
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            CachedNetworkImage(
              imageUrl: BASE_URL_IMAGES_UPLOADS + USERS_PATH + userImage,
              imageBuilder: (context, imageProvider) => Container(
                width: 60.0,
                height: 60.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image:
                      DecorationImage(image: imageProvider, fit: BoxFit.cover),
                ),
              ),
              placeholder: (context, url) => CircularProgressIndicator(
                color: AppCubit.get(context).isDark
                    ? secondaryColor
                    : primaryColor,
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            SizedBox(
              width: widthResponsive(
                context,
                17.0,
              ),
            ),
            Text(
              userName,
              style: Theme.of(context).textTheme.bodyText1,
            ),
          ],
        ),
      );
}
