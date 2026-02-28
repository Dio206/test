import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';

class CreateOrderScreen extends StatelessWidget {
  const CreateOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderProvider>();
    final isLoading = provider.state == OrderState.loading;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Оформление услуги', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Spacer(),
            Card(
              elevation: 4,
              shadowColor: Colors.black12,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildStatusIcon(provider),
                    const SizedBox(height: 24),
                    const Text(
                      'Создание нового заказа',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Нажмите кнопку ниже, чтобы подтвердить ваш выбор услуги',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 32),

                    if (provider.state == OrderState.success)
                      _buildSuccessMessage(provider.order?.orderId),

                    if (provider.state == OrderState.error)
                      _buildErrorMessage(provider.error),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            const Spacer(),

            SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: isLoading ? null : () => provider.submitOrder(123, 456),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: isLoading
                      ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                      : Text(
                    provider.state == OrderState.error ? 'Попробовать снова' : 'Создать заказ',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Виджет иконки в зависимости от состояния
  Widget _buildStatusIcon(OrderProvider provider) {
    IconData icon = Icons.shopping_bag_outlined;
    Color color = Colors.blue;

    if (provider.state == OrderState.success) {
      icon = Icons.check_circle_outline;
      color = Colors.green;
    } else if (provider.state == OrderState.error) {
      icon = Icons.error_outline;
      color = Colors.red;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 48, color: color),
    );
  }

  Widget _buildSuccessMessage(int? id) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Заказ #$id успешно создан!',
        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildErrorMessage(String? error) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        error ?? 'Произошла ошибка',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
      ),
    );
  }
}