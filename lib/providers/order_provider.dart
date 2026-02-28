import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

enum OrderState { initial, loading, success, error }

class OrderProvider extends ChangeNotifier {
  final OrderService _service = OrderService();

  OrderState state = OrderState.initial;
  String? error;
  Order? order;

  Future<void> submitOrder(int userId, int serviceId) async {
    state = OrderState.loading;
    error = null;
    notifyListeners();

    try {
      order = await _service.createOrder(userId, serviceId);
      state = OrderState.success;
    } catch (e) {
      state = OrderState.error;
      error = e.toString();
    } finally {
      notifyListeners();
    }
  }
}