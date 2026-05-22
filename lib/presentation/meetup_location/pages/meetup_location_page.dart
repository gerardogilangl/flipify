import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';
import 'package:secondhand_ecommerce/presentation/meetup_location/widgets/meetup_location_header.dart';
// import 'package:video_trimmer/video_trimmer.dart';

class MeetupLocationPage extends StatefulWidget {
  const MeetupLocationPage({super.key});

  @override
  State<MeetupLocationPage> createState() => _MeetupLocationPageState();
}

class _MeetupLocationPageState extends State<MeetupLocationPage> {
  TextEditingController dateController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const MeetupLocationHeader(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Date',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'DD/MM/YYYY',
                      onTap: () {
                        showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now()
                                    .add(const Duration(days: 30)))
                            .then((e) {
                          setState(() {
                            dateController.text =
                                DateFormat('dd/MM/yyyy').format(e!);
                          });
                        });
                      },
                      type: TextInputType.datetime,
                      controller: dateController,
                      suffixIcon: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/calendar.svg',
                          width: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Time',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'HH:MM',
                      onTap: () {
                        showTimePicker(
                                context: context, initialTime: TimeOfDay.now())
                            .then((e) {
                          setState(() {
                            timeController.text =
                                '${e!.hour.toString()}:${e.minute.toString()}';
                          });
                        });
                      },
                      type: TextInputType.datetime,
                      controller: timeController,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'City',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your city, district, and subdistrict',
                      type: TextInputType.name,
                      suffixIcon: const Icon(
                        Icons.search,
                        color: MainColors.primaryGray,
                      ),
                      controller: cityController,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Postal Code',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your post code',
                      type: TextInputType.name,
                      suffixIcon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: MainColors.primaryGray,
                      ),
                      controller: postalCodeController,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Address',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your delivery address',
                      type: TextInputType.name,
                      maxLines: 2,
                      controller: addressController,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Aditional Notes (optional)',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input notes for courier',
                      type: TextInputType.name,
                      maxLines: 2,
                      controller: notesController,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -2),
                  color: Colors.black.withOpacity(.12),
                  blurRadius: 10,
                )
              ],
            ),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: Size(MediaQuery.of(context).size.width, 50),
                backgroundColor: MainColors.primaryPurple,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Next',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
