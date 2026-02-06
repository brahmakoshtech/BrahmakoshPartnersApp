import 'dart:io';
import 'package:brahmakoshpartners/core/errors/exception.dart';
import 'package:brahmakoshpartners/core/routes/app_pages.dart';
import 'package:brahmakoshpartners/core/services/current_user.dart';
import 'package:brahmakoshpartners/features/registration/repository/registration_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class RegistrationController extends GetxController {
  final RegistrationRepository repository = RegistrationRepository();

  String? email;
  String? mobileNumber;

  /// ==========================================================
  /// TextEditing Controller
  /// ==========================================================

  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final timeController = TextEditingController();
  final placeController = TextEditingController();
  final gowthraController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final emailOtpController = TextEditingController();
  final phoneNoOtpController = TextEditingController();
  final phoneController = TextEditingController();

  /// ==========================================================
  /// variables
  /// ==========================================================

  RxBool isLoading = false.obs;
  RxBool obscurePassword = true.obs;

  final ImagePicker _picker = ImagePicker();

  Rx<File?> selectedImage = Rx<File?>(null);

  RxBool isWhatsappSelected = true.obs;
  bool get isPhoneValid => phoneController.text.trim().length == 10;
  bool get isEmailOtpValid => emailOtpController.text.trim().length == 6;
  bool get isPhoneOtpValid => phoneNoOtpController.text.trim().length == 6;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  @override
  onInit() {
    super.onInit();
    try {
      final details = CurrentUser().userDetails;
      email = details['email'];
      if (email == null && details['user'] != null) {
        email = details['user']['email'];
      }
    } catch (e) {
      debugPrint('Error getting email from CurrentUser: $e');
    }
  }

  /// ==========================================================
  /// PickDate
  /// ==========================================================

  Future<void> pickDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      dobController.text =
          '${date.day.toString().padLeft(2, '0')}-'
          '${date.month.toString().padLeft(2, '0')}-'
          '${date.year}';
    }
  }

  /// ==========================================================
  /// PickTime
  /// ==========================================================
  Future<void> pickTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      timeController.text = time.format(context);
    }
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image == null) {
      Get.snackbar(
        'Image Required',
        'Please select a clear face image',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    selectedImage.value = File(image.path);
  }

  void submitImg() {
    if (selectedImage.value == null) {
      Get.snackbar(
        'Missing Image',
        'Uploading an image is mandatory',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    // API upload later
    Get.snackbar(
      'Image Uploaded',
      'Your image has been uploaded successfully',
      snackPosition: SnackPosition.TOP,
    );
    Get.toNamed(AppPages.waitingapproval);
  }

  @override
  void onCloseLogin() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  /// ==========================================================
  /// Verify Email Otp
  /// ==========================================================

  /// -------- VALIDATION --------
  String? otpValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'OTP is required';
    }
    if (value.length < 4) {
      return 'Enter valid OTP';
    }
    return null;
  }

  /// -------- ACTION --------
  // void verifyOtp() {
  //   if (!formKey.currentState!.validate()) {
  //     Get.snackbar(
  //       'Invalid OTP',
  //       'Please enter the correct OTP',
  //       snackPosition: SnackPosition.TOP,
  //     );
  //     return;
  //   }

  //   // TODO: API verification later

  //   Get.snackbar(
  //     'OTP Verified',
  //     'Email verified successfully',
  //     snackPosition: SnackPosition.TOP,
  //   );

  //   Get.toNamed(AppPages.sendOtpNumber);
  // }

  /// ==========================================================
  /// Send Otp Phoneno
  /// ==========================================================

  void selectWhatsapp() {
    isWhatsappSelected.value = true;
  }

  void selectSms() {
    isWhatsappSelected.value = false;
  }

  String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length != 10) {
      return 'Enter valid 10-digit number';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Only digits allowed';
    }
    return null;
  }

  /// ---------- ACTION ----------
  // void submitPhoneOtp() {
  //   if (!formKey.currentState!.validate()) {
  //     Get.snackbar(
  //       'Invalid Number',
  //       'Please enter a valid mobile number',
  //       snackPosition: SnackPosition.TOP,
  //     );
  //     return;
  //   }

  //   phoneNoOtpController.clear();

  //   // TODO: API call (WhatsApp / SMS based on isWhatsappSelected)

  //   Get.snackbar(
  //     'OTP Sent',
  //     isWhatsappSelected.value ? 'OTP sent via WhatsApp' : 'OTP sent via SMS',
  //     snackPosition: SnackPosition.TOP,
  //   );

  //   Get.toNamed(AppPages.verifyMobileNoOtp);
  // }

  @override
  void onClosePhoneOtp() {
    phoneController.dispose();
    super.onClose();
  }



  void resendOtp() {
    Get.snackbar(
      'OTP Resent',
      'A new verification code has been sent',
      snackPosition: SnackPosition.TOP,
    );
  }

  @override
  void onClosePhone() {
    phoneNoOtpController.dispose();
    super.onClose();
  }

  /// ==========================================================
  /// Send Otp To Email
  /// ==========================================================
  Future<bool?> sendOtpToEmail({required email, required password}) async {
    isLoading.value = true;
    try {
      this.email = email;

      await repository.sendOtpToEmail(email: email, password: password);
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// ==========================================================
  /// Verify Otp Email
  /// ==========================================================

  Future<bool?> verifyOtp({otp}) async {
    isLoading.value = true;
    try {
      await repository.verifyOtpEmail(otp: otp, email: email!);
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool?> sendOtpToMobile({mobileNumber}) async {
    isLoading.value = true;
    try {
      this.mobileNumber = mobileNumber;
      await repository.sendOtpToMobile(
        mobileNumber: mobileNumber,
        email: email,
        whatsapp: isWhatsappSelected.value,
      );
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool?> verifyMobileOtp({otp}) async {
    if (otp == null || otp.trim().length != 6) {
      Get.snackbar(
        'Invalid OTP',
        'Please enter the 6-digit verification code',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }

    if (email == null) {
      // Try to reload email from current user if it's lost
       try {
        final details = CurrentUser().userDetails;
        email = details['email'] ?? details['user']?['email'];
      } catch (e) {
        debugPrint('Error recovering email: $e');
      }
      
      if (email == null) {
        Get.snackbar(
          'Error',
          'User session lost. Please try registering again.',
          snackPosition: SnackPosition.TOP,
        );
        return false;
      }
    }

    isLoading.value = true;
    try {
      if (mobileNumber == null) {
          // Try to recover mobile number
          try {
             final details = CurrentUser().userDetails;
             // Check various possible locations for phone/mobile
             mobileNumber = details['phone'] ?? details['mobile'] ?? details['user']?['phone'] ?? details['user']?['mobile'];
          } catch (e) {
             debugPrint('Error recovering mobile: $e');
          }
      }

      await repository.verifyMobileOtp(
        email: email,
        mobileNumber: mobileNumber,
        otp: otp,
        whatsapp: isWhatsappSelected.value,
      );
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool?> resendMobileOtp({otp}) async {
    isLoading.value = true;
    try {
      await repository.resendMobileOtp(
        email: email,
        whatsapp: isWhatsappSelected.value,
      );
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool?> submitRequest() async {
    isLoading.value = true;
    try {
      await repository.submitRequest(
        email: email,
        name: nameController.text,
        dob: dobController.text,
        placeOfBirth: placeController.text,
        timeOfBirth: timeController.text,
        gotra: gowthraController.text,
      );
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool?> uploadImage() async {
    isLoading.value = true;
    try {
      await repository.uploadImage(path: selectedImage.value!.path);
      return true;
    } on NoInternetException catch (_) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
