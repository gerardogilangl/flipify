import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ChatWriteFormWidget extends StatelessWidget {
  final TextEditingController messageController;
  final Function() onSendMessageTap;
  final FocusNode focusNode;
  const ChatWriteFormWidget({
    super.key,
    required this.messageController,
    required this.onSendMessageTap,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
          width: MediaQuery.of(context).size.width - 32,
          height: 52,
          decoration: BoxDecoration(
            color: MainColors.gray50,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: const EdgeInsets.only(
                  right: 8,
                ),
                child: SvgPicture.asset(
                  'assets/icons/attachment.svg',
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  child: TextFormField(
                    focusNode: focusNode,
                    controller: messageController,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    decoration: InputDecoration.collapsed(
                        hintText: 'Type your message...',
                        hintStyle: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: MainColors.gray400,
                        )),
                  ),
                ),
              ),
              InkWell(
                onTap: onSendMessageTap,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: MainColors.green500,
                  ),
                  child: SvgPicture.asset('assets/icons/microphone.svg'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
