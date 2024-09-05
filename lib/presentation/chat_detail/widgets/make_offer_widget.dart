import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MakeOfferWidget extends StatelessWidget {
  final TextEditingController priceController;
  final Function(String val) onSelectedPrice;
  final Function() onSubmitOffer;
  MakeOfferWidget({
    super.key,
    required this.priceController,
    required this.onSelectedPrice,
    required this.onSubmitOffer,
  });

  List<String> listPrice = [
    '4.950.000',
    '4.940.000',
    '4.930.000',
    '4.920.000',
    '4.900.000',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: MainColors.gray500,
                      width: .13,
                    ),
                    image: const DecorationImage(
                      image: AssetImage('assets/shop/nb.jpg'),
                    ),
                  ),
                ),
                Text(
                  'Current price: ',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    color: MainColors.gray500,
                  ),
                ),
                Text(
                  'Rp5.000.000',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: listPrice.map((e) {
                  return InkWell(
                    onTap: () {
                      onSelectedPrice(e);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 1),
                      decoration: BoxDecoration(
                        color: priceController.text == e
                            ? MainColors.green100
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: MainColors.green700,
                        ),
                      ),
                      child: Text(
                        e,
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: MainColors.green700,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Rp',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(
                  width: 4,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2,
                  height: 40,
                  child: TextFormField(
                    controller: priceController,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(bottom: 12),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.black,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: MainColors.blue50,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '😍 Very good offer!',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: MainColors.blue700,
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        'Higher chances of seller’s reply.',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: MainColors.blue700,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: onSubmitOffer,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(90, 50),
                    shadowColor: Colors.transparent,
                    backgroundColor: MainColors.primaryPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Submit',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
