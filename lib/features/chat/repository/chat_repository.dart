import 'package:brahmakoshpartners/core/network/api_service.dart';
import 'package:dio/dio.dart';

class ChatRepository extends ApiService {
  getMessages({required conversationId, int page = 1, int limit = 50}) async {
    try {
      final Response response = await apiClient.dio.get(
        "/api/chat/conversations/$conversationId/messages?page=$page&limit=$limit",
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }

  sendMessage({required conversationId, required message}) async {
    try {
      final payload = {"content": message, "messageType": "text"};
      final Response response = await apiClient.dio.post(
        "/api/chat/conversations/$conversationId/messages",
        data: payload,
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }

  markAsRead({required conversationId}) async {
    try {
      final Response response = await apiClient.dio.patch(
        "/api/chat/conversations/$conversationId/read",
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }

  getUnreadCount({required conversationId}) async {
    try {
      final Response response = await apiClient.dio.get(
        "/api/chat/unread-count",
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }

  endConversation({required conversationId}) async {
    try {
      final Response response = await apiClient.dio.patch(
        "/api/chat/conversations/$conversationId/end",
      );
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }
}
