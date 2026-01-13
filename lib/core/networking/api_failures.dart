import 'package:dio/dio.dart';

abstract class Failure {
  final String errMessage;

  const Failure(this.errMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errMessage);

  factory ServerFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('Connection timeout with API server');

      case DioExceptionType.sendTimeout:
        return ServerFailure('Send timeout in connection with API server');

      case DioExceptionType.receiveTimeout:
        return ServerFailure('Receive timeout in connection with API server');

      case DioExceptionType.badCertificate:
        return ServerFailure('Bad certificate');

      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioError.response?.statusCode,
          dioError.response?.data,
        );

      case DioExceptionType.cancel:
        return ServerFailure('Request to API server was cancelled');

      case DioExceptionType.connectionError:
        return ServerFailure('No internet connection');

      case DioExceptionType.unknown:
        if (dioError.message?.contains('SocketException') ?? false) {
          return ServerFailure('No internet connection');
        }
        return ServerFailure('Unexpected error occurred');

      default:
        return ServerFailure('Something went wrong');
    }
  }

  factory ServerFailure.fromResponse(int? statusCode, dynamic response) {
    // Handle null response
    if (response == null) {
      return ServerFailure('Server error: No response data');
    }

    // Handle string response
    if (response is String) {
      return ServerFailure('Server error: $response');
    }

    // Handle Map response
    if (response is Map<String, dynamic>) {
      // Try to get message from different possible keys
      String message = 'Server error';

      if (response.containsKey('message')) {
        message = response['message'].toString();
      } else if (response.containsKey('error')) {
        message = response['error'].toString();
      } else if (response.containsKey('detail')) {
        message = response['detail'].toString();
      } else if (response.containsKey('Message')) {
        message = response['Message'].toString();
      }

      // Add status code if available
      if (statusCode != null) {
        message = '$message (Status: $statusCode)';
      }

      return ServerFailure(message);
    }

    // Handle List response
    if (response is List) {
      return ServerFailure('Server error: Invalid response format (array)');
    }

    // Fallback
    return ServerFailure(
      'Server error${statusCode != null ? ' (Status: $statusCode)' : ''}',
    );
  }
}
