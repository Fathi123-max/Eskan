import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:haider/controllers/used/addpropertyController.dart';
import 'package:haider/controllers/used/catogryconroller.dart';
import 'package:haider/models/used/catogrymodel.dart';
import 'package:haider/controllers/used/currentUserInfoController.dart';
import 'package:haider/controllers/used/rentAndRentOutController.dart';
import 'package:haider/utills/customColors.dart';
import 'package:haider/utills/customToast.dart';
import 'package:haider/views/screens/screen_added_page.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import '../../controllers/used/citycontroller.dart';
import '../../utills/app_bindings.dart';

class AddDataScreen extends StatelessWidget {
  final String value;

  AddDataScreen({required this.value});

  final box = GetStorage();

  final AddPropertyController controller = Get.find();

  final RentAndRentOutController rentAndRentOutController = Get.find();

  final CurrentUserInfoController currentUserInfoController =
      Get.find();

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'addProperty',
      child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.arrow_back_ios_new)),
            ],
            elevation: 0.0,
          ),
          body: SingleChildScrollView(
              child: Form(
            key: controller.propertyFormKey,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Add Service'.tr,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: CustomColors.prime_color,
                          fontSize: 20),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Enter Service details to listed on Services'.tr,
                    textAlign: TextAlign.center,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Service Name'.tr,
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.addressEditTextController,
                    keyboardType: TextInputType.text,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'أدخل اسم العقار'.tr,
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.work,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null)
                        return 'Address  required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.address = value.toString();
                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Type of Service'.tr,
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Obx(() {
                  return GestureDetector(
                    onTap: () => showService(context),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 25, right: 25, top: 8, bottom: 2),
                      child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: CustomColors.prime_color, width: 1),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: Center(
                              child: Padding(
                            padding: const EdgeInsets.only(left: 5, right: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.hail,
                                  color: Colors.black54,
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child:                                 Text(
                                    "${Get.find<AddPropertyController>().selectedValue}"
                                        .tr,
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      showService(context);
                                    },
                                    icon: Icon(Icons.arrow_drop_down))
                              ],
                            ),
                          ))),
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Select City'.tr,
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Obx(() {
                  return GestureDetector(
                    onTap: () => showCitiesListDialog(context),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 25, right: 25, top: 8, bottom: 2),
                      child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: CustomColors.prime_color, width: 1),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: Center(
                              child: Padding(
                            padding: const EdgeInsets.only(left: 5, right: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.location_city_outlined,
                                  color: Colors.black54,
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    '${controller.selectedCity.value}',
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      showCitiesListDialog(context);
                                    },
                                    icon: Icon(Icons.arrow_drop_down))
                              ],
                            ),
                          ))),
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Select Area'.tr,
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.areaEditTextController,
                    keyboardType: TextInputType.text,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'Area'.tr,
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.location_on,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null) return 'Area  required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.area = value.toString().trim();
                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),
                // add sections

                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'المساحه',
                        style: TextStyle(
                            fontSize: 18,
                            color: CustomColors.secondary_color,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 25, right: 25, top: 8, bottom: 2),
                      child: TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        controller: controller.sizeEditTextController,
                        keyboardType: TextInputType.number,
                        cursorColor: CustomColors.prime_color,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          hintText: '',
                          focusedErrorBorder: new OutlineInputBorder(
                              borderRadius: new BorderRadius.circular(10.0),
                              borderSide: new BorderSide(
                                  color: CustomColors.prime_color)),
                          errorBorder: new OutlineInputBorder(
                              borderRadius: new BorderRadius.circular(10.0),
                              borderSide: new BorderSide(
                                  color: CustomColors.prime_color)),
                          enabledBorder: new OutlineInputBorder(
                              borderRadius: new BorderRadius.circular(10.0),
                              borderSide: new BorderSide(
                                  color: CustomColors.prime_color)),
                          focusedBorder: new OutlineInputBorder(
                              borderRadius: new BorderRadius.circular(10.0),
                              borderSide: new BorderSide(
                                  color: CustomColors.prime_color)),
                          labelText: 'المساحه بالمتر',
                          labelStyle: TextStyle(color: Colors.grey),
                          prefixIcon: Icon(
                            Icons.photo_size_select_small_outlined,
                            color: Colors.grey,
                          ),
                        ),
                        validator: (value) {
                          if (value == '' || value == null)
                            return 'Area  required';
                          return null;
                        },
                        onSaved: (value) {
                          controller.propertyModel.size = value.toString();
                          //authController.userModel.userEmail = value.toString();
                        },
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'غرف النوم',
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.bedroomsEditTextController,
                    keyboardType: TextInputType.number,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'عدد غرف النوم',
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.bed_outlined,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null)
                        return 'No of Bedrooms  required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.bedrooms = value.toString();
                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'الحمامات',
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.bathroomsTextController,
                    keyboardType: TextInputType.number,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'عدد الحمامات',
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.bathroom_outlined,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null)
                        return 'No of Bathrooms required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.bathrooms = value.toString();
                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'المطبخ',
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.kitchenEditTextController,
                    keyboardType: TextInputType.number,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'عدد المطابخ',
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.kitchen_outlined,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null)
                        return 'No of Kitchens required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.kitchen = value.toString();
                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'الاستقبال',
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.hallEditTextController,
                    keyboardType: TextInputType.number,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'عدد اماكن الاستقبال',
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.chair_outlined,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null) return 'hall required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.propertyFor = value.toString();
                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    value == 'sale' ? 'Price' : 'الايجار / الشهر',
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.priceEditTextController,
                    keyboardType: TextInputType.number,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: value == 'sale' ? 'Price' : 'الايجار',
                      labelStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(
                        Icons.label_important_outline,
                        color: Colors.grey,
                      ),
                    ),
                    validator: (value) {
                      if (value == '' || value == null) return 'Price required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.price = value.toString();
                    },
                  ),
                ),
                // end sections
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Description'.tr,
                    style: TextStyle(
                        fontSize: 18,
                        color: CustomColors.secondary_color,
                        fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(
                      left: 25, right: 25, top: 8, bottom: 2),
                  child: TextFormField(
                    maxLines: 5,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: controller.desEditTextController,
                    keyboardType: TextInputType.text,
                    cursorColor: CustomColors.prime_color,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: '',
                      focusedErrorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      errorBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      enabledBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      focusedBorder: new OutlineInputBorder(
                          borderRadius: new BorderRadius.circular(10.0),
                          borderSide:
                              new BorderSide(color: CustomColors.prime_color)),
                      labelText: 'Description'.tr,
                      labelStyle: TextStyle(color: Colors.grey),
                    ),
                    validator: (value) {
                      if (value == '' || value == null)
                        return 'Detailed Description required';
                      return null;
                    },
                    onSaved: (value) {
                      controller.propertyModel.descr = value.toString();

                      //authController.userModel.userEmail = value.toString();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(100, 40),
                          backgroundColor: CustomColors.prime_color),
                      child: Text(
                        "Select Images".tr,
                        style: TextStyle(color: CustomColors.Lite_color),
                      ),
                      onPressed: () {
                        controller.getImage();
                      }),
                ),
                Obx(() {
                  return controller.images.value.isEmpty
                      ? Container(
                          height: 0,
                          width: 0,
                        )
                      : Padding(
                          padding: const EdgeInsets.only(
                              left: 22, right: 22, top: 8),
                          child: GridView.count(
                            physics: ScrollPhysics(),
                            shrinkWrap: true,
                            crossAxisCount: 2,
                            children: List.generate(
                                controller.images.value.length, (index) {
                              final XFile image =
                                  controller.images.value[index];
                              return Padding(
                                padding: const EdgeInsets.all(2.0),
                                child: Card(
                                  clipBehavior: Clip.antiAlias,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Image.file(
                                        File(image.path),
                                        fit: BoxFit.cover,
                                      ),
                                      Align(
                                        alignment: AlignmentDirectional.topEnd,
                                        child: IconButton(
                                          tooltip: 'إزالة الصورة',
                                          icon: const Icon(
                                            Icons.close,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                          onPressed: () => controller
                                              .removeImage(image),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                }),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: controller.showLoadingBar == false
                        ? ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                minimumSize: Size(200, 50),
                                backgroundColor: CustomColors.green_color),
                            child: Text(
                              "Save Property".tr,
                              style: TextStyle(color: CustomColors.Lite_color),
                            ),
                            onPressed: () async {
                              if (controller.images.value.isEmpty) {
                                CustomToast.showToast('Please Select images');
                              } else {
                                if (!controller.propertyFormKey.currentState!
                                    .validate()) {
                                  return;
                                }

                                controller.propertyModel.city =
                                    controller.selectedCity.value;
                                // currentUserId will be set by PropertyServices using Firestore auto-ID
                                controller.propertyModel.propertyType =
                                    controller.selectedValue.value;
                                controller.propertyFormKey.currentState!.save();
                                controller.showLoadingBar(true);
                                String response = await controller
                                    .firestoreService
                                    .addproprtyToDatabase(
                                  controller.propertyModel,
                                  controller.images.value,
                                );
                                Get.off(() => SuccessScreen(
                                    property: controller.propertyModel));
                                if (response == 'Data added') {
                                  controller.showLoadingBar(false);
                                  // CustomToast.showToast('Proprty Added');
                                  Get.showSnackbar(GetSnackBar(
                                    message: 'Proprty Added',
                                    duration: Duration(milliseconds: 300),
                                  ));
                                  // sellPropertyController
                                  //     .getSellProprtyOfCurrentUser();

                                  rentAndRentOutController.getAllRentProperty();

                                  rentAndRentOutController
                                      .getRentOutProprtyOfCurrentUser();

                                  // sellPropertyController.getAllBuyingProperty();
                                  // currentUserInfoController.getUserInfo();
                                  controller.areaEditTextController.clear();
                                  controller.addressEditTextController.clear();
                                  controller.sizeEditTextController.clear();
                                  controller.bedroomsEditTextController.clear();
                                  controller.bathroomsTextController.clear();
                                  controller.kitchenEditTextController.clear();
                                  controller.desEditTextController.clear();
                                  controller.priceEditTextController.clear();
                                  controller.images.value = [];
                                } else {
                                  controller.showLoadingBar(false);
                                  Get.showSnackbar(GetSnackBar(
                                    message: 'Something went wrong',
                                  ));
                                  // CustomToast.showToast('Something went wrong');
                                }
                              }
                            })
                        : CircularProgressIndicator(
                            color: CustomColors.prime_color,
                          ),
                  );
                }),
              ],
            ),
          ))),
    );
  }

  Future<void> showCitiesListDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
            title: Text(
              'Select City'.tr,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: SingleChildScrollView(
                child: Column(
              children: [
                Text(""),
                Obx(() {
                  final cityController = Get.find<CityController>();
                  return ListView.builder(
                      shrinkWrap: true,
                      itemCount: cityController.cityList.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8.0),
                          child: InkWell(
                            onTap: () {
                              String cityName = cityController
                                  .cityList[index]
                                  .cityname!
                                  .tr;
                              Get.find<AddPropertyController>()
                                  .selectedCity
                                  .value = cityName;
                              Navigator.pop(context);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 12.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4.0,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${Get.find<CityController>().cityList[index].cityname!.tr}',
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  SizedBox(width: 16.0),
                                  Icon(
                                    Icons.location_city,
                                    color: CustomColors.prime_color,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      });
                }),
              ],
            )));
      },
    );
  }

  Future<void> showService(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: Text(
            'Select Service'.tr,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Obx(() {
            return ListView.builder(
                shrinkWrap: true,
                itemCount: Get.find<CategoryController>().categoryList.length,
                itemBuilder: (context, index) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        child: InkWell(
                          onTap: () {
                            String valName = Get.find<CategoryController>()
                                .categoryList[index]
                                .catogryname!
                                .tr;
                            Get.find<AddPropertyController>()
                                .selectedValue
                                .value = valName;
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: 200,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 12.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4.0,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${Get.find<CategoryController>().categoryList[index].catogryname!.tr}',
                                  style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Icon(
                                  Icons.design_services,
                                  color: CustomColors.prime_color,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                });
          }),
        );
      },
    );
  }
}

// showDialog(
//   context: context,
//   builder: (context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(8.0),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Choose a service',
//               style: TextStyle(
//                 fontSize: 18.0,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 16.0),
//             GridView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 childAspectRatio: 3 / 2,
//                 mainAxisSpacing: 16.0,
//                 crossAxisSpacing: 16.0,
//               ),
//               itemCount: controller.values.length,
//               itemBuilder: (context, index) {
//                 return InkWell(
//                   onTap: () {
//                     String serviceName = controller.values[index];
//                     controller.selectedValue.value = serviceName;
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8.0),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 4.0,
//                           offset: Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(
//                           Icons.work,
//                           color: CustomColors.orangeColor,
//                         ),
//                         SizedBox(width: 16.0),
//                         Expanded(
//                           child: Text(
//                             '${controller.values[index]}',
//                             style: TextStyle(
//                               fontSize: 16.0,
//                               fontWeight: FontWeight.normal,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   },
// );
