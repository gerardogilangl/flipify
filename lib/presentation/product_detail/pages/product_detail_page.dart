import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/blocs/product_detail_bloc.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/delivery_method_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/delivery_method_section_item.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/play_button_widget.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_description_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_action_sheet.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_bottom_navbar.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_section_item.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_information_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/seller_profile_card.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/seller_profile_section.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductData productDetail;
  const ProductDetailPage({
    super.key,
    required this.productDetail,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late ProductDetailBloc productDetailBloc;
  VideoPlayerController? videoController;
  MessageDatasource messageDatasource = sl<MessageDatasource>();
  LoginModels? login;
  ProductModels? productModels;

  @override
  void initState() {
    super.initState();
    setState(() {
      productDetailBloc =
          ProductDetailBloc(localDatasource: context.read<LocalDatasource>())
            ..add(FetchProductDetailResource());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => productDetailBloc,
      child: BlocConsumer<ProductDetailBloc, ProductDetailState>(
        listener: (context, state) {
          if (state is FetchProductDetailResourceSuccess) {
            setState(() {
              login = state.loginModels;
            });
          }
          if (state is OnChatSellerSuccess) {
            context.push('/chat-detail', extra: {
              'chatId':
                  '${login!.user.id}:${widget.productDetail.userId}:${widget.productDetail.id}',
              'secondId': widget.productDetail.userId,
              'productId': widget.productDetail.id.toString(),
              'secondUsername':
                  '${widget.productDetail.sellerFirstName} ${widget.productDetail.sellerLastName}',
              'productData': state.productDetail,
            });
          }
          if (state is OnChatSellerFailure) {
            context.push('/sign-in');
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              leading: InkWell(
                onTap: () {
                  context.pop();
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  size: 16,
                  color: Colors.black,
                ),
              ),
              title: Text(
                'Product Detail',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              actions: [
                if (login != null &&
                    login!.user.id == widget.productDetail.userId)
                  Container(
                    margin: const EdgeInsets.only(right: 16),
                    child: InkWell(
                      onTap: () {
                        ProductDetailActionSheet.showProductDetailActionSheet(
                            context, onShareTap: () {
                          Share.share(widget.productDetail.title);
                        });
                      },
                      child: const Icon(
                        Icons.more_vert,
                      ),
                    ),
                  ),
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CarouselSlider.builder(
                      itemCount: widget.productDetail.image.length,
                      itemBuilder: (context, index, realIdx) {
                        var e = widget.productDetail.image[index];
                        if (videoController != null) {
                          return AspectRatio(
                            aspectRatio: videoController!.value.aspectRatio,
                            child: VideoPlayer(videoController!),
                          );
                        }
                        if (e != null) {
                          return Container(
                            padding: const EdgeInsets.all(16),
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height / 2.5,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  '${ApiClients.mediaUrl}/$e',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(),
                                PlayButtonWidget(
                                  onTap: () {
                                    setState(() {
                                      videoController =
                                          VideoPlayerController.networkUrl(
                                        Uri.parse(
                                            'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
                                        videoPlayerOptions:
                                            VideoPlayerOptions(),
                                      )..initialize().then((_) {
                                              setState(() {});
                                            });
                                      videoController!.play();
                                    });
                                  },
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: MainColors.gray500.withOpacity(.6),
                                    borderRadius: BorderRadius.circular(200),
                                  ),
                                  child: Text(
                                    '${(index + 1)}/${widget.productDetail.image.length}',
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        return Container();
                      },
                      options: CarouselOptions(
                        aspectRatio: 1,
                        viewportFraction: 1,
                        enableInfiniteScroll: false,
                        onScrolled: (val) {
                          setState(() {
                            videoController = null;
                          });
                        },
                      )),
                  ProductInformationSection(
                    product: widget.productDetail,
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 16, bottom: 24),
                    width: MediaQuery.of(context).size.width,
                    height: 1,
                    color: MainColors.gray300,
                  ),
                  ProductDetailSection(
                    product: widget.productDetail,
                  ),
                  ProductDescriptionSection(
                    product: widget.productDetail,
                  ),
                  const DeliveryMethodSection(),
                  SellerProfileSection(
                    product: widget.productDetail,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
            bottomNavigationBar:
                login != null && login!.user.id == widget.productDetail.userId
                    ? Container(
                        width: MediaQuery.of(context).size.width,
                        height: 100,
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 35),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, -2),
                              blurRadius: 10,
                              color: Colors.black.withOpacity(.12),
                            )
                          ],
                        ),
                        child: MainSubmitButton(
                            isEnabled: true,
                            title: 'View insights',
                            onPressed: () {
                              context.push('/view-insight', extra: {
                                'product': widget.productDetail,
                              });
                            }),
                      )
                    : ProductDetailBottomNavbar(
                        onAddcartTap: () {},
                        onChatTap: () {
                          productDetailBloc.add(
                              OnChatSeller(productId: widget.productDetail.id));
                        },
                      ),
          );
        },
      ),
    );
  }
}
