import 'package:dio/dio.dart';
import 'config.dart';

class ApiClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: backendBaseUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<String> sendMessage(String message, List<Map<String, String>> history) async {
    try {
      final resp = await _dio.post(
        '/chat',
        data: {
          'message': message,
          'history': history,
        },
      );
      return resp.data['answer']?.toString() ?? 'No hay respuesta';
    } on DioException catch (e) {
      if (e.response != null) {
        return 'Error del servidor: ${e.response?.statusCode}';
      } else if (e.type == DioExceptionType.connectionTimeout) {
        return 'Error: tiempo de conexión agotado';
      } else if (e.type == DioExceptionType.receiveTimeout) {
        return 'Error: el servidor tardó demasiado en responder';
      } else {
        return 'Error de conexión: ${e.message}';
      }
    } catch (e) {
      return 'Error inesperado: $e';
    }
  }
}
