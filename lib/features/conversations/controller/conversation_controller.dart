import 'package:brahmakoshpartners/core/errors/exception.dart';
import 'package:brahmakoshpartners/features/conversations/repository/conversation_repository.dart';
import 'package:get/get.dart';

class ConversationController extends GetxController {
  final ConversationRepository repository = ConversationRepository();
  RxBool isLoading = false.obs;

  Future<bool?> fetchConversations() async {
    isLoading.value = true;
    try {
      await repository.getConversations();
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
}
