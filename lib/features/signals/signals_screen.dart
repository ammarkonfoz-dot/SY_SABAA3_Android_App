import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../shared_widgets/neon_card.dart';
import '../shared_widgets/section_header.dart';
import 'signals_controller.dart';

class SignalsScreen extends ConsumerWidget {
  const SignalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(signalsControllerProvider);
    final controller = ref.read(signalsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإشارات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refresh,
          ),
        ],
      ),
      body: state.when(
        data: (signals) => RefreshIndicator(
          onRefresh: controller.refresh,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: signals.length,
            itemBuilder: (context, index) {
              final signal = signals[index];
              final isBuy = signal.direction.toUpperCase() == 'BUY';
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: NeonCard(
                  onTap: () => _showDetails(context, signal),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Chip(
                            label: Text(
                              isBuy ? 'شراء' : 'بيع',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: isBuy
                                ? AppColors.neonGreen.withOpacity(0.2)
                                : AppColors.danger.withOpacity(0.2),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            signal.symbol,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            signal.timeframe,
                            style: const TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            'دخول: ${signal.entry}',
                            style: const TextStyle(color: AppColors.textPrimary),
                          ),
                          const Spacer(),
                          Text(
                            'جودة: ${signal.qualityScore.toStringAsFixed(0)}',
                            style: const TextStyle(color: AppColors.neonCyan),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'الوقت: ${formatDateTime(signal.time)}',
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.warning_amber, color: AppColors.warning),
                const SizedBox(height: 8),
                Text(e.toString(), textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: controller.refresh,
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDetails(BuildContext context, signal) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    signal.symbol,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    signal.timeframe,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _detailRow('الاتجاه', signal.direction),
              _detailRow('الدخول', signal.entry.toString()),
              _detailRow('وقف الخسارة', signal.sl.toString()),
              _detailRow('TP1', signal.tp1.toString()),
              _detailRow('TP2', signal.tp2.toString()),
              _detailRow('TP3', signal.tp3.toString()),
              _detailRow('الجودة', signal.qualityScore.toStringAsFixed(0)),
              _detailRow('الوقت', formatDateTime(signal.time)),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

