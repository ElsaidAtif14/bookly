import 'package:bookly/constants.dart';
import 'package:dio/dio.dart';



abstract class Failure {
  final String errMessage;
  Failure(this.errMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errMessage);

  factory ServerFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ServerFailure(kConnectionTimeoutError);

      case DioExceptionType.badCertificate:
        return ServerFailure('The server certificate is invalid🙂');

      case DioExceptionType.badResponse:
        final statusCode = dioError.response?.statusCode ?? 0;
        final data = dioError.response?.data;
        return ServerFailure.fromResponse(statusCode, data);

      case DioExceptionType.cancel:
        return ServerFailure('Request was cancelled❌');

      case DioExceptionType.connectionError:
        return ServerFailure('Failed to connect to the server🙂');

      case DioExceptionType.unknown:
        if (dioError.message!.contains('SocketException')) {
          return ServerFailure('No Internet Connection😊');
        }
        return ServerFailure('Unexpected error occurred');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    try {
      if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
        return ServerFailure(response['error']['message'] ?? 'Auth error');
      } else if (statusCode == 404) {
        return ServerFailure('Request not found');
      } else if (statusCode == 500) {
        return ServerFailure('Internal server error');
      } else {
        return ServerFailure('Unexpected server error');
      }
    } catch (_) {
      return ServerFailure('Invalid error format from server');
    }
  }
}
