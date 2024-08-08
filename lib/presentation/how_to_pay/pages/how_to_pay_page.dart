import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/order_detail_payment_section.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/order_detail_product_section.dart';

class HowToPayPage extends StatefulWidget {
  const HowToPayPage({super.key});

  @override
  State<HowToPayPage> createState() => _HowToPayPageState();
}

class _HowToPayPageState extends State<HowToPayPage> {
  List<String> listStep = [
    'Lakukan Log in pada aplikasi BCA Mobile',
    'Pilih m-BCA',
    'Masukkan kode akses m-BCA',
    'Pilih m-Transfer',
    'Pilih BCA Virtual Account',
    'Masukkan nomor BCA Virtual Account',
    'Masukkan PIN m-BCA',
    'Pembayaran selesai',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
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
            )),
        centerTitle: false,
        titleSpacing: 0,
        title: Text(
          'Order Details',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          OrderDetailProductSection(),
          OrderDetailPaymentSection(),
          Container(
            width: MediaQuery.of(context).size.width,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    'How to make payments',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'm-BCA',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_up,
                        size: 20,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: listStep.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var step = listStep[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 4),
                              padding: const EdgeInsets.all(1.3),
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: MainColors.circlePurple.withOpacity(.20),
                                shape: BoxShape.circle,
                              ),
                              child: Container(
                                width: 13.3,
                                height: 13.3,
                                decoration: const BoxDecoration(
                                  color: MainColors.circlePurple,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    (index + 1).toString(),
                                    style: MainFonts.secondaryFonts.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              step,
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 1,
                  color: MainColors.gray200,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
