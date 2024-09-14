import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:shimmer/shimmer.dart';

class ChatShimmerCard extends StatelessWidget {
  const ChatShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 48,
                      child: Stack(
                        children: [
                          Shimmer.fromColors(
                            highlightColor: Colors.grey[100]!,
                            baseColor: Colors.grey[300]!,
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer.fromColors(
                          highlightColor: Colors.grey[100]!,
                          baseColor: Colors.grey[300]!,
                          child: Container(
                            width: MediaQuery.of(context).size.width / 4,
                            height: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                        Shimmer.fromColors(
                          highlightColor: Colors.grey[100]!,
                          baseColor: Colors.grey[300]!,
                          child: Container(
                            margin: const EdgeInsets.only(top: 6),
                            width: MediaQuery.of(context).size.width / 1.8,
                            height: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    Shimmer.fromColors(
                      highlightColor: Colors.grey[100]!,
                      baseColor: Colors.grey[300]!,
                      child: Container(
                        width: MediaQuery.of(context).size.width / 8,
                        height: 12,
                        color: Colors.grey[400],
                      ),
                    ),
                    Shimmer.fromColors(
                      highlightColor: Colors.grey[100]!,
                      baseColor: Colors.grey[300]!,
                      child: Container(
                        margin: const EdgeInsets.only(top: 8),
                        width: 48,
                        height: 48,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: MainColors.gray300,
          ),
        ],
      ),
    );
  }
}
