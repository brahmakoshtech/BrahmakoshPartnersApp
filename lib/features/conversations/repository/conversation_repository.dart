import 'package:brahmakoshpartners/core/network/api_service.dart';
import 'package:dio/dio.dart';

class ConversationRepository extends ApiService {
  getConversations() async {
    try {
      final Response response = await apiClient.dio.get(
        "/api/chat/conversations",
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }

  createConversation({required partnerId}) async {
    try {
      final payload = {"partnerId": partnerId};
      final Response response = await apiClient.dio.post(
        "/api/chat/conversations",
        data: partnerId,
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }
}
