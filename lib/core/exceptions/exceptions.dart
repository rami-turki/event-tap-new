import 'package:dio/dio.dart';

abstract class Exceptions {}

/// No cached data available (e.g. offline-first read).
class EmptyCacheException extends Exceptions {
  final String message;
  EmptyCacheException([
    this.message = 'No saved data found. Pull to refresh or try again online.',
  ]);

  @override
  String toString() => message;
}

/// Device appears offline or network unreachable.
class OfflineException extends Exceptions {
  final String message;
  OfflineException([
    this.message =
        'You appear to be offline. Check your connection and try again.',
  ]);

  @override
  String toString() => message;
}

class ServerException extends Exceptions {
  final String message;
  final int? statusCode;

  ServerException(this.message, {this.statusCode});

  factory ServerException.unexpected([int? statusCode]) {
    final msg = statusCode != null
        ? 'Something went wrong on our side (code $statusCode). Please try again later.'
        : 'Something went wrong. Please try again later.';
    return ServerException(msg, statusCode: statusCode);
  }

  @override
  String toString() => message;
}

/// Pulls a human-readable message from typical JSON API bodies.
String? _messageFromResponse(dynamic data) {
  if (data == null) return null;
  if (data is String) {
    final t = data.trim();
    return t.isEmpty ? null : t;
  }
  if (data is Map) {
    for (final key in ['message', 'error', 'detail', 'msg', 'title']) {
      final v = data[key];
      if (v is String && v.trim().isNotEmpty) return v.trim();
    }
    final errors = data['errors'];
    if (errors is Map && errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is List && first.isNotEmpty) {
        final item = first.first;
        if (item is String && item.trim().isNotEmpty) return item.trim();
      }
      if (first is String && first.trim().isNotEmpty) return first.trim();
    }
  }
  return null;
}

Never handleDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.cancel:
      throw ServerException('The request was cancelled.');
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      throw ServerException(
        'The request took too long. Check your connection and try again.',
      );
    case DioExceptionType.badCertificate:
      throw ServerException(
        'Could not establish a secure connection. If this keeps happening, try another network.',
      );
    case DioExceptionType.connectionError:
      throw ServerException(
        'Could not reach the server. Check your internet connection and try again.',
      );
    case DioExceptionType.unknown:
      throw ServerException(
        'Could not complete the request. Check your connection and try again.',
      );
    case DioExceptionType.badResponse:
      final code = e.response?.statusCode;
      final fromBody = _messageFromResponse(e.response?.data);
      if (fromBody != null) {
        throw ServerException(fromBody, statusCode: code);
      }
      switch (code) {
        case 400:
          throw ServerException(
            'Invalid request. Please check your input and try again.',
            statusCode: code,
          );
        case 401:
          throw ServerException(
            'Your session has expired or you are not signed in. Please sign in again.',
            statusCode: code,
          );
        case 403:
          throw ServerException(
            "You don't have permission to perform this action.",
            statusCode: code,
          );
        case 404:
          throw ServerException(
            "We couldn't find what you're looking for.",
            statusCode: code,
          );
        case 409:
          throw ServerException(
            'This action conflicts with the current data. Refresh and try again.',
            statusCode: code,
          );
        case 422:
          throw ServerException(
            'Some information is invalid. Please review the form and try again.',
            statusCode: code,
          );
        case 429:
          throw ServerException(
            'Too many attempts. Please wait a moment and try again.',
            statusCode: code,
          );
        case 500:
        case 502:
        case 503:
          throw ServerException.unexpected(code);
        case 504:
          throw ServerException(
            'The server took too long to respond. Please try again.',
            statusCode: code,
          );
        default:
          throw ServerException.unexpected(code);
      }
  }
}
