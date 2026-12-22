import 'package:chefchaoun_app/Modules/Messages/members_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatelessWidget {
  String groupCover;
  String groupName;
  String chatType;
  int chatId;
  ChatScreen({
    required this.groupCover,
    required this.groupName,
    required this.chatId,
    required this.chatType,
  });
  var messageController = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      AppCubit.get(context).getMessages(
        chatType: chatType,
        id: chatId.toString(),
      );
      return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {
          if (state is GetMessagesSuccessState && !AppCubit.get(context).getMessagesLoading) {
            scrollController.jumpTo(scrollController.position.maxScrollExtent);
          }
          if (state is SendMessagesSuccessState) {
            messageController.clear();
            scrollController.animateTo(
                scrollController.position.maxScrollExtent,
                duration: Duration(milliseconds: 200),
                curve: Curves.easeInOut);
          }
        },
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              elevation: 0.5,
              titleSpacing: 0.0,
              leading: backScreen(context: context),
              title: Row(
                children: [
                  CircleAvatar(
                    radius: 20.0,
                    backgroundImage: NetworkImage(
                      groupCover,
                    ),
                  ),
                  SizedBox(
                    width: widthResponsive(
                      context,
                      20.0,
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        navigateTo(
                          context,
                          MembersScreen(
                            chatType: chatType,
                            chatId: chatId.toString(),
                            groupCover: groupCover,
                          ),
                        );
                      },
                      child: Text(
                        groupName,
                      ),
                    ),
                  )
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: cubit.getMessagesLoading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : cubit.messages.isNotEmpty
                          ? ListView.separated(
                              controller: scrollController,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) => ChatBubble(
                                msgTime: DateTime.parse(
                                    cubit.messages[index].msgDate!),
                                text: cubit.messages[index].msgText!,
                                isCurrentUser: cubit.messages[index].senderId ==
                                    int.parse(ID!),
                                image: cubit.messages[index].userImage!,
                                name: cubit.messages[index].senderName!,
                              ),
                              separatorBuilder: (context, index) => SizedBox(
                                height: 1.0,
                              ),
                              itemCount: cubit.messages.length,
                            )
                          : Center(
                              child: Text(
                                getLang(context).no_messages,
                                style: Theme.of(context).textTheme.bodyText1,
                              ),
                            ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(
                        15.0,
                      ),
                    ),
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: messageController,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.all(15.0),
                              border: InputBorder.none,
                              hintText: 'Type a message',
                            ),
                          ),
                        ),
                        Container(
                          height: 50.0,
                          color: cubit.isDark ? secondaryColor : primaryColor,
                          child: MaterialButton(
                            minWidth: 1.0,
                            onPressed: () {
                              if (messageController.text.isNotEmpty) {
                                cubit.sendMessage(
                                  chatType: chatType,
                                  chatId: chatId.toString(),
                                  text: messageController.text,
                                  date: DateTime.now().toString(),
                                  senderId: int.parse(ID!),
                                  name: NAME!,
                                  image: IMAGE!,
                                );
                              }
                            },
                            child: const Icon(
                              Icons.send,
                              size: 16.0,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }
}

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    Key? key,
    required this.text,
    required this.isCurrentUser,
    required this.image,
    required this.name,
    required this.msgTime,
  }) : super(key: key);
  final String name;
  final String image;
  final String text;
  final DateTime msgTime;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isCurrentUser ? 64.0 : 16.0,
        4,
        isCurrentUser ? 16.0 : 64.0,
        4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isCurrentUser)
            CircleAvatar(
              radius: 23.0,
              backgroundImage: NetworkImage(
                BASE_URL_IMAGES_UPLOADS + USERS_PATH + image.toString(),
              ),
            ),
          if (isCurrentUser)
            const SizedBox(
              width: 4.0,
            ),
          Expanded(
            child: Align(
              alignment:
                  isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: isCurrentUser ? Colors.blue : Colors.grey[300],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: isCurrentUser
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context)
                            .textTheme
                            .headline1!
                            .copyWith(fontSize: 14),
                      ),
                      Text(
                        text,
                        textAlign:
                            isCurrentUser ? TextAlign.start : TextAlign.end,
                        style: Theme.of(context).textTheme.bodyText1!.copyWith(
                            color:
                                isCurrentUser ? Colors.white : Colors.black87),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat.jm().format(msgTime),
                            style:
                                Theme.of(context).textTheme.caption!.copyWith(
                                      color: isCurrentUser
                                          ? Colors.white70
                                          : Colors.grey,
                                    ),
                          ),
                          Text(
                            DateFormat('yyyy-MM-dd').format(msgTime),
                            style:
                                Theme.of(context).textTheme.caption!.copyWith(
                                      color: isCurrentUser
                                          ? Colors.white70
                                          : Colors.grey,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (!isCurrentUser)
            const SizedBox(
              width: 4.0,
            ),
          if (!isCurrentUser)
            CircleAvatar(
              radius: 23.0,
              backgroundImage: NetworkImage(
                BASE_URL_IMAGES_UPLOADS + USERS_PATH + image.toString(),
              ),
            ),
        ],
      ),
    );
  }
}
