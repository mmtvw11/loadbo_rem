import 'package:flutter/material.dart';

import '../../loads/domain/load.dart';

class DeliveryConfirmationScreen extends StatelessWidget {
  const DeliveryConfirmationScreen({
    required this.load,
    super.key,
  });

  final Load load;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Подтверждение доставки')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 76,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Экран завершения доставки',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${load.origin} → ${load.destination}',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 20),
              Text(
                'Это пока только экран интерфейса. Доставка не подтверждена и статус не сохранён. '
                'Реальное подтверждение добавим после подключения backend.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Вернуться к перевозке'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}