import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/category_models/category_models.dart';
import 'package:secondhand_ecommerce/data/entities/condition_models/condition_models.dart';
import 'package:secondhand_ecommerce/data/entities/material_models/material_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_condition/product_condition.dart';
import 'package:secondhand_ecommerce/presentation/add_product/blocs/add_product_bloc.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/add_product_bottom_navbar.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/add_product_header.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/more_details_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/product_condition_information_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/product_media_button.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/selected_image_card.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/sub_category_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/video_trimmer_page.dart';
import 'package:secondhand_ecommerce/presentation/camera_picker/camera_picker_page.dart';
import 'package:secondhand_ecommerce/presentation/gallery_picker/gallery_picker_page.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/attachment_action_sheet.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/loading_dialog.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_checkbox_widget.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_dropdown_form_field.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/switch_button_widget.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/failure_snackbar.dart';
import 'package:video_trimmer/video_trimmer.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  AddProductBloc addProductBloc = AddProductBloc();
  bool isShowDetail = false;
  bool isInstant = false;
  bool isMailDelivery = false;
  bool isMeetup = false;
  String selectedInstant = '';

  List<Map<String, dynamic>> selectedFiles = [];
  ProductCondition? selectedProductCondition;

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController widthController = TextEditingController(text: '0');
  TextEditingController heightController = TextEditingController(text: '0');
  TextEditingController lengthController = TextEditingController(text: '0');
  TextEditingController weightController = TextEditingController(text: '0');

  TextEditingController categoryController = TextEditingController();
  TextEditingController brandController = TextEditingController();
  TextEditingController materialController = TextEditingController();
  TextEditingController stockController = TextEditingController();

  CategoryModels? category;
  CategoryData? selectedCategory;
  ConditionModels? condition;
  ConditionData? selectedCondition;
  MaterialModels? material;
  MaterialData? selectedMaterial;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => addProductBloc..add(FetchAddProductResource()),
      child: BlocConsumer<AddProductBloc, AddProductState>(
        listener: (context, state) {
          print(state);
          if (state is OpenGalleryFailure) {
            FailureSnackbar.showFailureSnackbar(context, title: state.message);
          }
          if (state is CompleteGalleryEditVideoLoading) {
            LoadingDialog.showLoadingDialog(context);
          }
          if (state is CompleteGalleryEditVideo) {
            context.pop();
          }
          if (state is GalleryPickerFinished) {
            context.pop();
            setState(() {
              selectedFiles = state.selectedFiles;
            });
          }
          if (state is SubmitNewProductLoading) {
            LoadingDialog.showLoadingDialog(context);
          }
          if (state is SubmitNewProductFailure) {
            FailureSnackbar.showFailureSnackbar(context, title: state.message);
            context.pop();
          }
          if (state is SubmitNewProductSuccess) {
            context.pop();
            context.pushReplacement('/shop-now');
          }
          if (state is FetchAddProductResourceSuccess) {
            setState(() {
              category = state.category;
              condition = state.conditon;
              material = state.material;
            });
          }
        },
        builder: (context, state) {
          if (state is CompleteGalleryEditVideo) {
            return VideoTrimmerPage(
              file: state.file,
              selectedFiles: state.selectedFile,
            );
          }
          if (state is OpenCameraSuccess) {
            return CameraPickerPage(
              listPaths: state.listPaths,
              onFinishedCapture: (results) {
                for (var e in results) {
                  setState(() {
                    selectedFiles.add({
                      'thumbnail': e.path.toString(),
                      'file': File.fromUri(Uri.parse(e.path)),
                      'type': 'photo',
                      'uploaded': true,
                    });
                  });
                }
                addProductBloc.add(BackToInitial());
              },
            );
          }
          if (state is OpenGallerySuccess) {
            return GalleryPickerPage(
              listPaths: state.listPaths,
              selectedFiles: selectedFiles,
              onFileSelected: (Map<String, dynamic> file) {
                setState(() {
                  if (selectedFiles
                          .where((e) => e['thumbnail'] == file['thumbnail'])
                          .firstOrNull !=
                      null) {
                    selectedFiles.removeWhere(
                        (e) => e['thumbnail'] == file['thumbnail']);
                  } else {
                    selectedFiles.add(file);
                  }
                });
              },
            );
          }
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: const AddProductHeader(),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'About product',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Row(
                          children: selectedFiles.map((e) {
                            var index = selectedFiles.indexOf(e);
                            return SelectedImageCard(
                              index: index,
                              data: e,
                              onRemoveTap: () {
                                setState(() {
                                  selectedFiles.remove(e);
                                });
                              },
                            );
                          }).toList(),
                        ),
                        ProductMediaButton(
                          onTap: () {
                            AttachmentActionSheet.showAttachmentActionSheet(
                              context,
                              onCameraTap: () {
                                addProductBloc.add(OpenCameraEvent());
                              },
                              onGalleryTap: () {
                                addProductBloc.add(OpenGalleryEvent());
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'Category',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        MainDropdownFormField(
                          title: '- Select category -',
                          controller: categoryController,
                          onTap: () {
                            if (category != null) {
                              SubCategoryBottomSheet.showSubCategoryBottomSheet(
                                context,
                                onCategorySelected: (val) {
                                  print(val);
                                  setState(() {
                                    categoryController.text = val.name;
                                    selectedCategory = val;
                                  });
                                },
                                category: category!.result,
                              );
                            }
                          },
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 16),
                          child: Text(
                            'Product Listing Title',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input your listing title/product name',
                          type: TextInputType.name,
                          controller: titleController,
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          child: Text(
                            'Product Description',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input your product description',
                          type: TextInputType.name,
                          maxLines: 3,
                          controller: descriptionController,
                        ),
                        if (condition != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(bottom: 8, top: 8),
                                child: Row(
                                  children: [
                                    Text(
                                      'Product Condition',
                                      style: MainFonts.mainFonts.copyWith(
                                        fontSize: 14,
                                        color: MainColors.gray900,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      child: InkWell(
                                        onTap: () {
                                          ProductConditionInformationBottomSheet
                                              .showProductConditionInformationBottomSheet(
                                                  context);
                                        },
                                        child: const Icon(
                                          Icons.info_outline,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: condition!.result.map((e) {
                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        selectedCondition = e;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: selectedCondition == e
                                            ? MainColors.purple50
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: selectedCondition == e
                                                ? MainColors.purple700
                                                : Colors.black),
                                      ),
                                      child: Text(
                                        e.title,
                                        style: MainFonts.mainFonts.copyWith(
                                          fontSize: 12,
                                          color: MainColors.gray700,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 8, top: 16),
                          child: Text(
                            'Price',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input price of your product',
                          type: TextInputType.number,
                          controller: priceController,
                          prefixIcon: Container(
                            margin: const EdgeInsets.only(top: 16, left: 16),
                            child: Text(
                              'Rp',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: MainColors.gray900,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'Product Size',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Text(
                          'Width',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input product width (include packaging)',
                          type: TextInputType.number,
                          controller: widthController,
                          suffixIcon: Container(
                            margin: const EdgeInsets.only(top: 16, left: 16),
                            child: Text(
                              'cm',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: MainColors.gray900,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'Length',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input product length (include packaging)',
                          type: TextInputType.number,
                          controller: lengthController,
                          suffixIcon: Container(
                            margin: const EdgeInsets.only(top: 16, left: 16),
                            child: Text(
                              'cm',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: MainColors.gray900,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'Height',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input product height (include packaging)',
                          type: TextInputType.number,
                          controller: heightController,
                          suffixIcon: Container(
                            margin: const EdgeInsets.only(top: 16, left: 16),
                            child: Text(
                              'cm',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: MainColors.gray900,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'Weight',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        MainFormfieldWidget(
                          label: 'Input product weight (include packaging)',
                          type: TextInputType.number,
                          controller: weightController,
                          suffixIcon: Container(
                            margin: const EdgeInsets.only(top: 16, left: 16),
                            child: Text(
                              'kg',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: MainColors.gray900,
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'More details',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  isShowDetail = !isShowDetail;
                                });
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.only(top: 16, bottom: 12),
                                child: Row(
                                  children: [
                                    Text(
                                      isShowDetail ? 'Hide' : 'Show',
                                      style: MainFonts.mainFonts.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: MainColors.primaryPurple,
                                      ),
                                    ),
                                    Icon(
                                      isShowDetail
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                      color: MainColors.primaryPurple,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'Optional information, but it will help buyers to find your listing easier and ask fewer questions.',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (isShowDetail)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Brand (optional)',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: MainDropdownFormField(
                                  title: '- Choose brand of the item -',
                                  onTap: () {
                                    // List<String> listBrand = [
                                    //   'Adidas',
                                    //   'Asics',
                                    //   'Bancroft',
                                    //   'Dunlop',
                                    //   'Head',
                                    //   'Nike',
                                    //   'Prince',
                                    //   'Tecnifibre',
                                    //   'Under Armour',
                                    //   'Volki',
                                    //   'Wilson',
                                    //   'Yonex',
                                    // ];
                                    // MoreDetailBottomSheet
                                    //     .showMoreDetailBottomSheet(
                                    //   context,
                                    //   title: 'Brand',
                                    //   list: listBrand,
                                    // );
                                  },
                                  controller: brandController,
                                ),
                              ),
                              Text(
                                'Material (optional)',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: MainDropdownFormField(
                                  title: '- Choose material -',
                                  onTap: () {
                                    if (material != null) {
                                      MoreDetailBottomSheet
                                          .showMoreDetailBottomSheet(context,
                                              title: 'Material',
                                              list: material!,
                                              onSelected: (MaterialData data) {
                                        setState(() {
                                          selectedMaterial = data;
                                          materialController.text = data.name;
                                        });
                                        Navigator.pop(context);
                                      });
                                    }
                                  },
                                  controller: materialController,
                                ),
                              ),
                              Text(
                                'Stock (optional)',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              MainFormfieldWidget(
                                label: 'Input stock',
                                type: TextInputType.number,
                                controller: stockController,
                              ),
                            ],
                          ),
                        Container(
                          margin: const EdgeInsets.only(top: 8, bottom: 12),
                          child: Text(
                            'Deal method',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          'Choose deal method that you preferred.',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Instant',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SwitchButtonWidget(
                                  isEnabled: isInstant,
                                  onTap: () {
                                    setState(() {
                                      isInstant = !isInstant;
                                    });
                                  }),
                            ],
                          ),
                        ),
                        MainCheckboxWidget(
                          label: 'Go send (3 hrs)',
                          val: 'GJK',
                          selectedVal: selectedInstant,
                          onTap: () {
                            setState(() {
                              if (selectedInstant == 'GJK') {
                                selectedInstant = '';
                              } else {
                                selectedInstant = 'GJK';
                              }
                            });
                          },
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          child: MainCheckboxWidget(
                            label: 'Grab express (within 1 day)',
                            val: 'GRB',
                            selectedVal: selectedInstant,
                            onTap: () {
                              setState(() {
                                if (selectedInstant == 'GRB') {
                                  selectedInstant = '';
                                } else {
                                  selectedInstant = 'GRB';
                                }
                              });
                            },
                          ),
                        ),
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: 1,
                          color: MainColors.gray200,
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Mailing & delivery',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SwitchButtonWidget(
                                  isEnabled: isMailDelivery,
                                  onTap: () {
                                    setState(() {
                                      isMailDelivery = !isMailDelivery;
                                    });
                                  }),
                            ],
                          ),
                        ),
                        MainCheckboxWidget(
                          label: 'JNE (1 - 2 days)',
                          val: 'JNE',
                          selectedVal: selectedInstant,
                          onTap: () {
                            setState(() {
                              if (selectedInstant == 'JNE') {
                                selectedInstant = '';
                              } else {
                                selectedInstant = 'JNE';
                              }
                            });
                          },
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          width: MediaQuery.of(context).size.width,
                          height: 1,
                          color: MainColors.gray200,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Meet up (cash on delivery)',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SwitchButtonWidget(
                                isEnabled: isMeetup,
                                onTap: () {
                                  setState(() {
                                    isMeetup = !isMeetup;
                                  });
                                }),
                          ],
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
            bottomNavigationBar: AddProductBottomNavbar(
              onCreateTap: () {
                if (selectedCondition != null && selectedCategory != null) {
                  addProductBloc.add(SubmitNewProduct(
                    stock: stockController.text,
                    title: titleController.text,
                    category: selectedCategory!.id.toString(),
                    description: descriptionController.text,
                    price: int.parse(priceController.text),
                    dimensionWidth: int.parse(widthController.text),
                    dimensionHeight: int.parse(heightController.text),
                    dimensionLength: int.parse(lengthController.text),
                    dimensionWeight: int.parse(weightController.text),
                    brand: brandController.text,
                    material:
                        selectedMaterial != null ? selectedMaterial!.id : '',
                    condition: selectedCondition!.id,
                    file: selectedFiles,
                  ));
                } else {
                  FailureSnackbar.showFailureSnackbar(context,
                      title: 'Please fill the blank fields!');
                }
              },
            ),
          );
        },
      ),
    );
  }
}
