import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/checkout_bottom_sheet.dart';
import 'package:shimmer/shimmer.dart';

class ChatDetailHeader extends StatelessWidget implements PreferredSizeWidget {
  // final ChatDummies chat;
  final ProductData? product;
  final String? secondName;
  final bool isSeller;

  const ChatDetailHeader({
    super.key,
    // required this.chat,
    this.product,
    this.secondName,
    required this.isSeller,
  });

  @override
  Size get preferredSize => const Size.fromHeight(140);

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
      centerTitle: false,
      titleSpacing: 0,
      leadingWidth: 50,
      title: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 4),
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(
                  'https://static-00.iconduck.com/assets.00/profile-default-icon-2048x2045-u3j7s5nj.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                secondName ?? 'N/A',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (isSeller)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: MainColors.green100,
                    border: Border.all(
                      color: MainColors.green700,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    'Seller',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: MainColors.green700,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          child: const Icon(
            Icons.more_vert,
            color: Colors.black,
          ),
        ),
      ],
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(76),
          child: Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 1,
                color: MainColors.gray50,
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        product != null
                            ? Container(
                                margin: const EdgeInsets.only(right: 8),
                                child: Image.asset(
                                  'assets/shop/nb.jpg',
                                  width: 60,
                                  height: 60,
                                ),
                              )
                            : Container(
                                margin: const EdgeInsets.only(right: 8),
                                child: Shimmer.fromColors(
                                  highlightColor: Colors.grey[100]!,
                                  baseColor: Colors.grey[300]!,
                                  child: Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[400],
                                    ),
                                  ),
                                ),
                              ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            product == null
                                ? Shimmer.fromColors(
                                    highlightColor: Colors.grey[100]!,
                                    baseColor: Colors.grey[300]!,
                                    child: Container(
                                      width: 60,
                                      height: 15,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[400],
                                      ),
                                    ),
                                  )
                                : Text(
                                    product != null ? product!.title : 'N/A',
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  ),
                            product == null
                                ? Container(
                                    margin: const EdgeInsets.only(top: 5),
                                    child: Shimmer.fromColors(
                                      highlightColor: Colors.grey[100]!,
                                      baseColor: Colors.grey[300]!,
                                      child: Container(
                                        width: 100,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[400],
                                        ),
                                      ),
                                    ),
                                  )
                                : Text(
                                    product != null
                                        ? product!.priceDeal != null
                                            ? CurrencyFormatter.formatCurrency
                                                .format(int.parse(product!
                                                    .priceDeal!
                                                    .split('.')
                                                    .first))
                                            : CurrencyFormatter.formatCurrency
                                                .format(int.parse(product!.price
                                                    .split('.')
                                                    .first))
                                        : '',
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ],
                        ),
                      ],
                    ),
                    // if (chat.type == 'make-offer')
                    //   ElevatedButton(
                    //     onPressed: () {
                    //       CheckoutBottomSheet.showCheckoutBottomSheet(context);
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //       minimumSize: const Size(75, 32),
                    //       shadowColor: Colors.transparent,
                    //       backgroundColor: Colors.white,
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(100),
                    //         side: const BorderSide(
                    //           color: Colors.black,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Text(
                    //       'Buy Now',
                    //       style: MainFonts.mainFonts.copyWith(
                    //         fontSize: 12,
                    //         color: Colors.black,
                    //         fontWeight: FontWeight.w500,
                    //       ),
                    //     ),
                    //   ),
                  ],
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 1,
                color: MainColors.gray300,
              ),
            ],
          )),
    );
  }
}
