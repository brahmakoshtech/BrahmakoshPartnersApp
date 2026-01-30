import 'package:brahmakoshpartners/core/services/socket_service.dart';
import 'package:brahmakoshpartners/features/auth/controller/auth_controller.dart';
import 'package:brahmakoshpartners/features/registration/controller/registration_controller.dart';
import 'package:get/get.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController());
    Get.put(RegistrationController());
    Get.put(SocketService());
  }
}
