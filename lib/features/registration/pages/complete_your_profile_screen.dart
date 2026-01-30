import 'package:brahmakoshpartners/core/components/custome_textfield.dart';
import 'package:brahmakoshpartners/core/components/validators.dart';
import 'package:brahmakoshpartners/core/routes/app_pages.dart';
import 'package:brahmakoshpartners/features/registration/controller/registration_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';

class CompleteProfileScreen extends StatelessWidget {
  CompleteProfileScreen({super.key});

  final controller = Get.find<RegistrationController>();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: Colours.appBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              20.w,
              24.h,
              20.w,
              MediaQuery.of(context).viewInsets.bottom + 24.h,
            ),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// HEADER
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'ॐ',
                          style: TextStyle(
                            fontFamily: Fonts.bold,
                            fontSize: 36.sp,
                            color: Colours.orangeFF9F07,
                          ),
                        ),
                        12.verticalSpace,
                        Text(
                          'Complete Your Profile',
                          style: TextStyle(
                            fontFamily: Fonts.bold,
                            fontSize: 24.sp,
                            color: Colours.whiteCAD0CD,
                          ),
                        ),
                        6.verticalSpace,
                        Text(
                          'This helps us personalise your experience',
                          style: TextStyle(
                            fontFamily: Fonts.regular,
                            fontSize: 14.sp,
                            color: Colours.grey75879A,
                          ),
                        ),
                      ],
                    ),
                  ),

                  32.verticalSpace,

                  /// CARD
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      gradient: Colours.cardGradient.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Column(
                      children: [
                        CustomTextField(
                          controller: controller.nameController,
                          label: 'Full Name',
                          hintText: 'Enter your full name',
                          validator: Validators.name,
                        ),

                        20.verticalSpace,

                        GestureDetector(
                          onTap: () => controller.pickDate(context),
                          child: AbsorbPointer(
                            child: CustomTextField(
                              controller: controller.dobController,
                              label: 'Date of Birth',
                              hintText: 'DD-MM-YYYY',
                              prefixIcon: const Icon(Icons.calendar_today),
                              validator: (v) =>
                                  v == null || v.isEmpty ? 'Required' : null,
                            ),
                          ),
                        ),

                        20.verticalSpace,

                        GestureDetector(
                          onTap: () => controller.pickTime(context),
                          child: AbsorbPointer(
                            child: CustomTextField(
                              controller: controller.timeController,
                              label: 'Time of Birth',
                              hintText: 'HH:MM',
                              prefixIcon: const Icon(Icons.access_time),
                              validator: (v) =>
                                  v == null || v.isEmpty ? 'Required' : null,
                            ),
                          ),
                        ),

                        20.verticalSpace,

                        CustomTextField(
                          controller: controller.placeController,
                          label: 'Place of Birth',
                          hintText: 'City / Town',
                          validator: (v) =>
                              v == null || v.trim().isEmpty ? 'Required' : null,
                        ),

                        20.verticalSpace,

                        CustomTextField(
                          controller: controller.gowthraController,
                          label: 'Gowthra',
                          hintText: 'Enter gowthra',
                          validator: (v) =>
                              v == null || v.trim().isEmpty ? 'Required' : null,
                        ),
                      ],
                    ),
                  ),

                  32.verticalSpace,

                  /// SUBMIT
                  SizedBox(
                    width: double.infinity,
                    height: 54.h,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) {
                          Get.snackbar(
                            'Invalid Details',
                            'Please correct the highlighted fields',
                            snackPosition: SnackPosition.TOP,
                          );
                          return;
                        }

                        controller.submitRequest().then((e) {
                          if (e == true) {
                            Get.offAllNamed(AppPages.uploadProfileImage);
                          }
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colours.orangeFF9F07,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28.r),
                        ),
                        elevation: 0,
                      ),
                      child: Obx(
                        () => controller.isLoading.value
                            ? CircularProgressIndicator()
                            : Text(
                                'Submit Request',
                                style: TextStyle(
                                  fontFamily: Fonts.bold,
                                  fontSize: 16.sp,
                                  color: Colours.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
