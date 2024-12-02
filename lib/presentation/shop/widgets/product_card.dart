import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/data/entities/wishlist_models/wishlist_models.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_condition_indicator.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class ProductCard extends StatefulWidget {
  final ProductDummies? product;
  final ProductData? productData;
  final WishlistData? wishlistData;
  final Function()? onWishlistTap;

  const ProductCard({
    super.key,
    this.product,
    this.productData,
    this.onWishlistTap,
    this.wishlistData,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  String mediaType = '';
  VideoPlayerController? videoPlayerController;
  NetworkImage? errorImage;
  @override
  void initState() {
    super.initState();
    if (widget.productData != null && widget.productData!.image.isNotEmpty) {
      setState(() {
        mediaType = widget.productData!.image.isNotEmpty &&
                widget.productData!.image.first != null
            ? lookupMimeType(widget.productData!.image.first!) ?? ''
            : '';

        // if (mediaType.contains('video')) {
        //   print('${ApiClients.mediaUrl}/${widget.productData!.image.first}');
        //   videoPlayerController = VideoPlayerController.networkUrl(
        //     Uri.parse(
        //         '${ApiClients.mediaUrl}/${widget.productData!.image.first}'),
        //     videoPlayerOptions: VideoPlayerOptions(),
        //   )..initialize().then((_) {
        //       setState(() {});
        //     }).catchError((e) {
        //       print(e);
        //     });
        //   videoPlayerController!.play();
        // }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (widget.productData != null) {
          context.push('/product-detail', extra: {
            'product': widget.productData,
          });
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 2.3,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          border: Border.all(color: MainColors.gray60),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 1.27),
              color: Colors.black.withOpacity(.12),
              blurRadius: 2.54,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!mediaType.contains('video'))
              Container(
                height: MediaQuery.of(context).size.height / 4.5,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8)),
                  image: DecorationImage(
                    image: errorImage ??
                        NetworkImage(
                          widget.productData != null &&
                                  widget.productData!.image.isNotEmpty &&
                                  widget.productData!.image.first != null
                              ? '${ApiClients.mediaUrl}/${widget.productData!.image.first}'
                              : 'https://images.tokopedia.net/img/cache/700/VqbcmM/2023/11/7/8effe035-c2e0-4785-8f60-60079ff785ab.jpg',
                        ),
                    fit: BoxFit.cover,
                    onError: (err, stack) {
                      setState(() {
                        errorImage = const NetworkImage(
                            'https://images.tokopedia.net/img/cache/700/VqbcmM/2023/11/7/8effe035-c2e0-4785-8f60-60079ff785ab.jpg');
                      });
                    },
                  ),
                ),
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.onWishlistTap != null)
                      InkWell(
                        onTap: widget.onWishlistTap,
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 2),
                                color: Colors.black.withOpacity(.12),
                                blurRadius: 12,
                              )
                            ],
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/favorite_outlined.svg',
                            width: 24,
                            colorFilter: const ColorFilter.mode(
                                Colors.white, BlendMode.srcIn),
                          ),
                        ),
                      ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(10),
                height: MediaQuery.of(context).size.height / 4.5,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8)),
                ),
                child: Stack(
                  children: [
                    const ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8)),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (widget.onWishlistTap != null)
                          InkWell(
                            onTap: widget.onWishlistTap,
                            child: Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    offset: const Offset(0, 2),
                                    color: Colors.black.withOpacity(.12),
                                    blurRadius: 12,
                                  )
                                ],
                              ),
                              child: SvgPicture.asset(
                                'assets/icons/favorite_outlined.svg',
                                width: 24,
                                colorFilter: const ColorFilter.mode(
                                    Colors.white, BlendMode.srcIn),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            Container(
              margin: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.productData != null)
                    ProductConditionIndicator(
                      productData: widget.productData,
                    ),
                  Text(
                    widget.product != null
                        ? widget.product!.title
                        : widget.wishlistData != null &&
                                widget.wishlistData!.product.title != null
                            ? widget.wishlistData!.product.title
                            : widget.productData != null
                                ? widget.productData!.title
                                : '',
                    maxLines: 2,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      widget.product != null
                          ? widget.product!.price
                          : widget.wishlistData != null &&
                                  widget.wishlistData != null
                              ? CurrencyFormatter.formatCurrency.format(
                                  int.parse(widget.wishlistData!.product.price
                                      .toString()
                                      .split('.')
                                      .first))
                              : widget.productData != null
                                  ? CurrencyFormatter.formatCurrency.format(
                                      int.parse(widget.productData!.price
                                          .split('.')
                                          .first))
                                  : '',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: MainColors.neutral600,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        child: Image.asset(
                          'assets/icons/marker_outlined_black.png',
                          width: 16,
                        ),
                      ),
                      Text(
                        // widget.product != null
                        // ? widget.product!.location
                        // : widget.wishlistData != null &&
                        //         widget.wishlistData!.productDetail != null
                        //     ? widget.wishlistData!.productDetail!.seller!
                        //             .location ??
                        //         '-'
                        // :
                        "-",
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          color: MainColors.gray600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
