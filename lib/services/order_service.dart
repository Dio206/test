import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../core/api_exceptions.dart';

class OrderService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://example.com/api',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ));

  final bool _useMock = true;

  Future<Order> createOrder(int userId, int serviceId) async {
    if (_useMock) {
      await Future.delayed(const Duration(seconds: 2));

      return Order(
        orderId: 777,
        status: 'created',
        paymentUrl: 'https://example.com/pay/777',
      );
    }

    try {
      final response = await _dio.post(
        '/orders',
        data: {
          'userId': userId,
          'serviceId': serviceId,
        },
      );

      final dynamic rawData = response.data;

      if (rawData is! Map<String, dynamic> && rawData is! List) {
        throw ApiException('Неверный формат ответа от сервера (ожидался JSON)');
      }

      if (rawData is List) {
        if (rawData.isNotEmpty) {
          return Order.fromJson(rawData[0] as Map<String, dynamic>);
        } else {
          throw ApiException('Сервер вернул пустой список заказов');
        }
      }

      return Order.fromJson(rawData as Map<String, dynamic>);

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ApiException('Время ожидания истекло. Проверьте интернет-соединение.');
      }

      if (e.error is SocketException) {
        throw ApiException('Сервер недоступен. Проверьте сеть.');
      }

      if (e.response != null) {
        final serverData = e.response?.data;
        String? serverMessage;

        if (serverData is Map) {
          serverMessage = serverData['message']?.toString();
        }

        throw ApiException(serverMessage ?? 'Ошибка сервера: ${e.response?.statusCode}');
      }

      throw ApiException('Сетевая ошибка: ${e.message}');
    } catch (e) {
      debugPrint('Unexpected error in OrderService: $e');
      throw ApiException('Произошла непредвиденная ошибка');
    }
  }
}