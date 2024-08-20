import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_condition_indicator.dart';

class ProductCard extends StatelessWidget {
  final ProductDummies? product;
  final ProductData? productData;
  const ProductCard({
    super.key,
    this.product,
    this.productData,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push('/product-detail');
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
            Container(
              height: MediaQuery.of(context).size.height / 4.5,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                image: DecorationImage(
                  image: NetworkImage(
                    product != null
                        ? product!.image
                        : 'https://images.tokopedia.net/img/cache/700/VqbcmM/2023/11/7/8effe035-c2e0-4785-8f60-60079ff785ab.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    'assets/icons/favorite_outlined.svg',
                    width: 24,
                    colorFilter:
                        const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (product != null)
                    ProductConditionIndicator(product: product!),
                  Text(
                    product != null ? product!.title : productData!.title,
                    maxLines: 2,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      product != null
                          ? product!.price
                          : 'Rp${productData!.price}',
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
                        product != null ? product!.location : "Jakarta",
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
