import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/offering_models/offering_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';

import 'package:secondhand_ecommerce/presentation/chat_detail/chat_detail_bloc/chat_detail_bloc.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_bubble_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/make_offer_bottom_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_detail_header.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/receive_offer_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/failure_snackbar.dart';

class ChatDetailPage extends StatefulWidget {
  final String chatId;
  final String secondId;
  final String productId;
  final String secondUsername;

  final ProductDetailModels? productData;
  const ChatDetailPage({
    super.key,
    required this.chatId,
    required this.secondId,
    required this.productId,
    required this.secondUsername,
    this.productData,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  LocalDatasource localDatasource = LocalDatasource();
  ChatDetailBloc? chatDetailBloc;
  LoginModels? login;
  int bottomIndex = 0;
  ProductDetailModels? productDetail;

  TextEditingController priceController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  ScrollController scrollController = ScrollController();

  FocusNode chatFocusNode = FocusNode();
  String lastChat = '';

  bool isLoading = true;

  OfferingModels? offering;

  @override
  void initState() {
    super.initState();
    setState(() {
      login = localDatasource.loginData;
      chatDetailBloc =
          ChatDetailBloc(localDatasource: context.read<LocalDatasource>());
      if (widget.productData != null) {
        // productDetail = widget.productData;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => chatDetailBloc!
        ..add(
          FetchChatDetailResources(
            chatId: widget.chatId,
            productId: widget.productId,
            buyerId: widget.productData!.result.product.userId != login!.user.id
                ? login!.user.id
                : widget.secondId,
          ),
        ),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: MainColors.teal50,
          appBar: ChatDetailHeader(
            secondName: widget.secondUsername,
            isSeller: productDetail != null &&
                login != null &&
                productDetail!.result.product.userId == login!.user.id,
            productDetail: productDetail,
          ),
          body: BlocConsumer<ChatDetailBloc, ChatDetailState>(
            listener: (context, state) {
              if (state is FetchChatDetailResourcesSuccess) {
                setState(() {
                  login = state.login;
                  productDetail = state.productData;
                  offering = state.offeringModels;

                  scrollToMax();
                });
              }
              if (state is SendChatMessageSuccess) {
                setState(() {
                  scrollToMax();
                  chatFocusNode.unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                  messageController.text = '';
                });
              }
              if (state is SendChatMessageFailure) {
                scrollToMax();
                FailureSnackbar.showFailureSnackbar(context,
                    title: state.message);
                chatFocusNode.unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
                setState(() {
                  messageController.text = '';
                });
              }
              if (state is ResponseOfferSuccess) {
                chatDetailBloc!.add(
                  FetchChatDetailResources(
                    chatId: widget.chatId,
                    productId: widget.productId,
                    buyerId: widget.secondId,
                  ),
                );
                if (offering != null && offering!.result != null) {
                  chatDetailBloc!.add(
                    SendChatMessage(
                      isCreateOffer: false,
                      offer: offering!.result!.first.value.toString(),
                      chatId: widget.chatId,
                      secondId: widget.secondId,
                      message: lastChat,
                      productId: widget.productData != null
                          ? widget.productData!.result.product.id.toString()
                          : widget.productId,
                      secondUsername: widget.secondUsername,
                      offerStatus: state.offerStatus,
                    ),
                  );
                }
              }
            },
            builder: (context, state) {
              return StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection('messages')
                      .doc(widget.chatId)
                      .collection('details')
                      .orderBy('timeStamp')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && login != null) {
                      isLoading = false;

                      var list = snapshot.data!.docs.map((e) {
                        return e.data();
                      }).toList();

                      lastChat =
                          list.isNotEmpty ? list.last['lastMessage'] : '';
                      return GroupedListView<Map<String, dynamic>, String>(
                        controller: scrollController,
                        padding: const EdgeInsets.all(16),
                        elements: list,
                        groupBy: (element) => DateFormat('yyyy-MM-dd').format(
                            DateTime.fromMillisecondsSinceEpoch(
                                element['timeStamp'].seconds * 1000)),
                        groupSeparatorBuilder: (String groupByValue) {
                          var type = '';
                          var difference = DateTime.parse(groupByValue)
                              .difference(DateTime.now())
                              .inDays;

                          if (difference == 0) {
                            type = 'Today';
                          } else if (difference == -1) {
                            type = 'Yesterday';
                          } else if (difference <= -6) {
                            type = DateFormat('EEEE')
                                .format(DateTime.parse(groupByValue));
                          } else {
                            type = groupByValue;
                          }
                          return Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(200),
                                color: MainColors.gray500,
                              ),
                              child: Text(
                                type,
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        },
                        itemBuilder: (context, Map<String, dynamic> element) {
                          return ChatBubbleWidget(
                            e: element,
                            userId: login!.user.id,
                          );
                        },
                        useStickyGroupSeparators: false,
                        floatingHeader: true,
                        order: GroupedListOrder.ASC,
                      );
                    }
                    return Center(
                        child: Container(
                            width: 50,
                            height: 50,
                            child: const CircularProgressIndicator()));
                  });
            },
          ),
          bottomNavigationBar: productDetail != null &&
                  productDetail!.result.product.userId != login!.user.id
              ? Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: ChatDetailBottomWidget(
                    productData: widget.productData,
                    index: bottomIndex,
                    onTabChanged: (val) {
                      setState(() {
                        bottomIndex = val;
                      });
                    },
                    priceController: priceController,
                    onSelectedPrice: (String val) {
                      setState(() {
                        priceController.text = val;
                      });
                    },
                    messageController: messageController,
                    onSendMessageTap: () {
                      chatDetailBloc!.add(
                        SendChatMessage(
                            chatId: widget.chatId,
                            secondId: widget.secondId,
                            message: messageController.text,
                            productId: widget.productData != null
                                ? widget.productData!.result.product.id
                                    .toString()
                                : widget.productId,
                            secondUsername: widget.secondUsername,
                            isCreateOffer: false),
                      );
                    },
                    focusNode: chatFocusNode,
                    onSubmitOffer: () {
                      chatDetailBloc!.add(
                        SendChatMessage(
                            offer: priceController.text.split('.').first,
                            chatId: widget.chatId,
                            secondId: widget.secondId,
                            message: lastChat,
                            productId: widget.productData != null
                                ? widget.productData!.result.product.id
                                    .toString()
                                : widget.productId,
                            secondUsername: widget.secondUsername,
                            isCreateOffer: true),
                      );
                    },
                  ),
                )
              : productDetail != null
                  ? ReceiveOfferBottomSheet(
                      index: bottomIndex,
                      onTabChanged: (val) {
                        setState(() {
                          bottomIndex = val;
                        });
                      },
                      productDetail: productDetail,
                      messageController: messageController,
                      onSendMessageTap: () {
                        chatDetailBloc!.add(
                          SendChatMessage(
                              chatId: widget.chatId,
                              secondId: widget.secondId,
                              message: messageController.text,
                              productId: widget.productData!.result.product.id
                                  .toString(),
                              secondUsername: widget.secondUsername,
                              isCreateOffer: false),
                        );
                      },
                      focusNode: chatFocusNode,
                      offering: offering,
                      onResponseOffer: (String val) {
                        chatDetailBloc!.add(ResponseOffer(
                          action: val,
                          id: offering!.result!.first.id,
                        ));
                      },
                    )
                  : const SizedBox(),
        ),
      ),
    );
  }

  void scrollToMax() {
    Future.delayed(const Duration(milliseconds: 100)).then((e) {
      scrollController.animateTo(
          scrollController.position.maxScrollExtent + 100,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeIn);
    });
  }
}
