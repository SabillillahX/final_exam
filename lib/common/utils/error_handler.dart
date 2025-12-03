import 'dart:io';

import 'package:dio/dio.dart';

import 'error_source.dart';

class ErrorHandler implements Exception {
  late Failure failure;

  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      failure = _handleDioError(error);
    } else {
      failure = _handleDefaultError(error);
    }
  }

  Failure _handleDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return DataSource.connectTimeout.getFailure();

      case DioExceptionType.sendTimeout:
        return DataSource.sendTimeout.getFailure();

      case DioExceptionType.receiveTimeout:
        return DataSource.receiveTimeout.getFailure();

      case DioExceptionType.badResponse:
        return _handleBadResponse(dioError);

      case DioExceptionType.cancel:
        return DataSource.cancelled.getFailure();

      case DioExceptionType.connectionError:
        return _handleConnectionError(dioError);

      case DioExceptionType.badCertificate:
        return Failure(
          code: ResponseCode.unknown,
          message: ResponseMessage.certificateException,
        );

      case DioExceptionType.unknown:
        return _handleUnknownDioError(dioError);
    }
  }

  Failure _handleBadResponse(DioException dioError) {
    final statusCode = dioError.response?.statusCode;
    final responseData = dioError.response?.data;

    final serverMessage = _extractErrorMessage(responseData);

    switch (statusCode) {
      case 400:
        return Failure(
          code: ResponseCode.badRequest,
          message: serverMessage ?? ResponseMessage.badRequest,
        );

      case 401:
        return Failure(
          code: ResponseCode.unauthorised,
          message: serverMessage ?? ResponseMessage.unauthorised,
        );

      case 403:
        return Failure(
          code: ResponseCode.forbidden,
          message: serverMessage ?? ResponseMessage.forbidden,
        );

      case 404:
        return Failure(
          code: ResponseCode.notFound,
          message: serverMessage ?? ResponseMessage.notFound,
        );

      case 405:
        return Failure(
          code: ResponseCode.methodNotAllowed,
          message: serverMessage ?? ResponseMessage.methodNotAllowed,
        );

      case 409:
        return Failure(
          code: ResponseCode.conflict,
          message: serverMessage ?? ResponseMessage.conflict,
        );

      case 413:
        return Failure(
          code: ResponseCode.requestEntityTooLarge,
          message: serverMessage ?? ResponseMessage.requestEntityTooLarge,
        );

      case 422:
        return Failure(
          code: ResponseCode.badRequest,
          message: serverMessage ?? ResponseMessage.badRequest,
        );

      case 429:
        return Failure(
          code: ResponseCode.tooManyRequests,
          message: serverMessage ?? ResponseMessage.tooManyRequests,
        );

      case 488: // Custom business logic error
        return Failure(
          code: 488,
          message: serverMessage ?? ResponseMessage.storageFullError,
        );

      case 500:
      case 502:
      case 503:
      case 504:
        return Failure(
          code: ResponseCode.internalServerError,
          message: serverMessage ?? ResponseMessage.internalServerError,
        );

      default:
        return Failure(
          code: statusCode ?? ResponseCode.unknown,
          message: serverMessage ?? ResponseMessage.unknown,
        );
    }
  }

  Failure _handleConnectionError(DioException dioError) {
    if (dioError.message?.contains('SocketException') == true) {
      return Failure(
        code: ResponseCode.noInternetConnection,
        message: ResponseMessage.socketException,
      );
    }

    if (dioError.message?.contains('Network is unreachable') == true) {
      return Failure(
        code: ResponseCode.noInternetConnection,
        message: ResponseMessage.connectionError,
      );
    }

    return DataSource.noInternetConnection.getFailure();
  }

  Failure _handleUnknownDioError(DioException dioError) {
    if (dioError.error is SocketException) {
      return DataSource.noInternetConnection.getFailure();
    }

    if (dioError.error is FormatException) {
      return Failure(
        code: ResponseCode.unknown,
        message: ResponseMessage.formatException,
      );
    }

    return DataSource.unknown.getFailure();
  }

  Failure _handleDefaultError(dynamic error) {
    if (error is SocketException) {
      return DataSource.noInternetConnection.getFailure();
    }

    if (error is FormatException) {
      return Failure(
        code: ResponseCode.unknown,
        message: ResponseMessage.formatException,
      );
    }

    if (error is TypeError) {
      return Failure(
        code: ResponseCode.unknown,
        message:
            "Terjadi kesalahan pada data, $error",
      );
    }

    return Failure(
      code: ResponseCode.defaultError,
      message: "${ResponseMessage.defaultError}: ${error.toString()}",
    );
  }

  String? _extractErrorMessage(dynamic responseData) {
    if (responseData == null) return null;

    if (responseData is Map<String, dynamic>) {
      if (responseData['message'] is String) {
        final message = responseData['message'] as String;
        if (message.isNotEmpty) return message;
      }

      if (responseData['errors'] is Map<String, dynamic>) {
        final errors = responseData['errors'] as Map<String, dynamic>;

        if (errors['message'] is String) {
          final message = errors['message'] as String;
          if (message.isNotEmpty) return message;
        }

        if (errors.isNotEmpty) {
          final firstError = errors.values.first;
          if (firstError is List && firstError.isNotEmpty) {
            return firstError.first.toString();
          }
          if (firstError is String) {
            return firstError;
          }
        }
      }

      if (responseData['errors'] is String) {
        final errors = responseData['errors'] as String;
        if (errors.isNotEmpty) return errors;
      }

      if (responseData['data'] is Map<String, dynamic>) {
        final data = responseData['data'] as Map<String, dynamic>;
        if (data['message'] is String) {
          final message = data['message'] as String;
          if (message.isNotEmpty) return message;
        }
      }
    }

    return null;
  }
}

extension ErrorHandlerExtension on ErrorHandler {
  String get message => failure.message;

  int get code => failure.code;

  bool get isNetworkError => [
        ResponseCode.connectTimeout,
        ResponseCode.sendTimeout,
        ResponseCode.receiveTimeout,
        ResponseCode.noInternetConnection,
      ].contains(failure.code);

  /// Check if error is server related
  bool get isServerError => failure.code >= 500 && failure.code < 600;

  /// Check if error is client related
  bool get isClientError => failure.code >= 400 && failure.code < 500;

  /// Check if error requires authentication
  bool get requiresAuth => failure.code == ResponseCode.unauthorised;

  /// Check if error is related to permissions
  bool get isPermissionError => failure.code == ResponseCode.forbidden;
}
