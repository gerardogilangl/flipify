import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/presentation/chat/chat_bloc/chat_bloc.dart';
import 'package:secondhand_ecommerce/presentation/chat/widgets/chat_card_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat/widgets/chat_shimmer_card.dart';
import 'package:shimmer/shimmer.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  ChatBloc? chatBloc;
  LoginModels? login;
  RefreshController refreshController = RefreshController();

  @override
  void initState() {
    super.initState();
    setState(() {
      chatBloc = ChatBloc(localDatasource: context.read<LocalDatasource>());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => chatBloc!..add(FetchChatResources()),
      child: BlocConsumer<ChatBloc, ChatState>(
        listener: (context, state) {
          if (state is FetchChatResourcesSuccess) {
            setState(() {
              login = state.login;
            });
          }

          if (state is FetchChatDetailSuccess) {
            context.push('/chat-detail', extra: {
              'chatId': state.chatId,
              'secondId': state.secondId,
              'productId': state.productId,
              'secondUsername': state.secondUsername,
              'productData': state.productData,
            });
            chatBloc!.add(FetchChatResources());
          }
        },
        builder: (context, state) {
          if (state is FetchChatResourcesSuccess) {
            return StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('messages')
                    .where(Filter.or(Filter('firstId', isEqualTo: login!.pid),
                        Filter('secondId', isEqualTo: login!.pid)))
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData && login != null) {
                    var data = snapshot.data!.docs;

                    return SmartRefresher(
                      controller: refreshController,
                      onRefresh: () {
                        setState(() {});
                        refreshController.refreshCompleted();
                      },
                      child: SingleChildScrollView(
                        child: Column(
                            children: data.reversed.map((e) {
                          return ChatCardWidget(
                            data: null,
                            onTap: () {
                              chatBloc!.add(FetchChatDetail(
                                  chatId: e.id,
                                  secondId: e.data()['firstId'] == login!.pid
                                      ? e.data()['secondId']
                                      : e.data()['firstId'],
                                  productId: e.data()['productId'],
                                  secondUsername:
                                      e.data()['firstId'].toString() ==
                                              login!.pid.toString()
                                          ? e.data()['secondUsername']
                                          : e.data()['firstUsername']));
                            },
                            chat: e,
                            login: login!,
                          );
                        }).toList()),
                      ),
                    );
                  }
                  return ListView.builder(
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return const ChatShimmerCard();
                      });
                });
          }
          return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return const ChatShimmerCard();
              });
        },
      ),
    );
  }
}
