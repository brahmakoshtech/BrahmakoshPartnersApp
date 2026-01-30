import 'package:brahmakoshpartners/core/errors/exception.dart';
import 'package:brahmakoshpartners/core/routes/app_pages.dart';
import 'package:brahmakoshpartners/core/services/current_user.dart';
import 'package:brahmakoshpartners/core/services/socket_service.dart';
import 'package:brahmakoshpartners/core/services/tokens.dart';
import 'package:brahmakoshpartners/features/auth/repository/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart';

class AuthController extends GetxController {
  final AuthRepository repository = AuthRepository();
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  RxBool obscurePassword = true.obs;
  RxBool isLoading = false.obs;

  /// ---------------- VALIDATORS ----------------

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!value.contains('@')) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Minimum 6 characters required';
    }
    return null;
  }

  /// ---------------- ACTIONS ----------------

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      Get.snackbar(
        'Invalid Details',
        'Please correct the highlighted fields',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    isLoading.value = true;

    // Fake API delay
    await Future.delayed(const Duration(milliseconds: 600));

    isLoading.value = false;

    /// TEMP logic – replace with API response
    final bool isRegistered = DateTime.now().second % 2 == 1;

    if (isRegistered) {
      Get.offAllNamed(AppPages.bottomNav);
    } else {
      Get.offAllNamed(AppPages.bottomNav);
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<bool?> loginWithEmailAndPassword({
    required email,
    required password,
  }) async {
    isLoading.value = true;
    try {
      await repository.loginWithEmail(email: email, password: password);
      return true;
    } on NoInternetException catch (e) {
      Get.snackbar("No Internet !", "Internet connection not available");
      return false;
    } on ApiException catch (e) {
      Get.snackbar("Error !", e.message);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  handleAppOpen() async {
    final token = await Tokens.token;

    final step = CurrentUser().getStep();
    if (step == 1) {
      Get.toNamed(AppPages.sendOtpNumber);
    } else if (step == 2) {
      Get.toNamed(AppPages.completeYourProfile);
    } else if (step == 3) {
      Get.find<SocketService>().connect(token);
      Get.toNamed(AppPages.bottomNav);
    } else {
      Get.toNamed(AppPages.loginScreen);
    }
  }

  signOut() {
    CurrentUser().clear();
    Tokens.clear();
    return true;
  }

  signInWithGoogle() {
    try {} catch (e) {}
  }
}
