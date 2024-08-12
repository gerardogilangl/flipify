import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/blocs/product_detail_bloc.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/delivery_method_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/delivery_method_section_item.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/play_button_widget.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_description_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_bottom_navbar.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_section_item.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_information_section.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/seller_profile_card.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/seller_profile_section.dart';
import 'package:video_player/video_player.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late ProductDetailBloc productDetailBloc;
  VideoPlayerController? videoController;

  @override
  void initState() {
    super.initState();
    setState(() {
      productDetailBloc =
          ProductDetailBloc(localDatasource: context.read<LocalDatasource>());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => productDetailBloc,
      child: BlocConsumer<ProductDetailBloc, ProductDetailState>(
        listener: (context, state) {
          if (state is OnChatSellerSuccess) {
            context.push('/chat-detail', extra: {
              'chat': ChatDummies.listChats().first,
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
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CarouselSlider.builder(
                      itemCount: 4,
                      itemBuilder: (context, index, realIdx) {
                        if (videoController != null) {
                          return AspectRatio(
                            aspectRatio: videoController!.value.aspectRatio,
                            child: VideoPlayer(videoController!),
                          );
                        }
                        return Container(
                          padding: const EdgeInsets.all(16),
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 2.5,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/shop/example-1.png',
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
                                      videoPlayerOptions: VideoPlayerOptions(),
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
                                  '${(index + 1)}/4',
                                  style: MainFonts.mainFonts.copyWith(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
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
                  const ProductInformationSection(),
                  Container(
                    margin: const EdgeInsets.only(top: 16, bottom: 24),
                    width: MediaQuery.of(context).size.width,
                    height: 1,
                    color: MainColors.gray300,
                  ),
                  const ProductDetailSection(),
                  const ProductDescriptionSection(),
                  const DeliveryMethodSection(),
                  const SellerProfileSection(),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
            bottomNavigationBar: ProductDetailBottomNavbar(
              onAddcartTap: () {},
              onChatTap: () {
                productDetailBloc.add(OnChatSeller());
              },
            ),
          );
        },
      ),
    );
  }
}
