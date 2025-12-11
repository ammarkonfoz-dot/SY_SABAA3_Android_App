import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../shared_widgets/neon_card.dart';
import '../shared_widgets/section_header.dart';
import '../shared_widgets/stat_row.dart';
import '../shared_widgets/toggle_row.dart';
import 'dashboard_controller.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardControllerProvider);
    final controller = ref.read(dashboardControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الرئيسية'),
        actions: [
          IconButton(
            onPressed: () => controller.refresh(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: state.when(
        data: (engine) => RefreshIndicator(
          onRefresh: controller.refresh,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: NeonCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'حالة المحرك',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                engine.engineOnline
                                    ? Icons.power
                                    : Icons.power_off,
                                color: engine.engineOnline
                                    ? AppColors.neonGreen
                                    : AppColors.danger,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                engine.engineOnline ? 'نشط' : 'متوقف',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: engine.engineOnline
                                      ? AppColors.neonGreen
                                      : AppColors.danger,
                                ),
                              ),
                              const Spacer(),
                              if (engine.engineOnline)
                                FilledButton(
                                  onPressed: controller.stopEngine,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.danger,
                                  ),
                                  child: const Text('إيقاف'),
                                )
                              else
                                FilledButton(
                                  onPressed: controller.startEngine,
                                  child: const Text('تشغيل'),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _statusPill(
                                'MT5',
                                engine.mt5Connected,
                                icon: Icons.sync,
                              ),
                              const SizedBox(width: 8),
                              _statusPill(
                                'Telegram',
                                engine.telegramConnected,
                                icon: Icons.send,
                              ),
                              const Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'زوج العمل: ${engine.currentSymbol}',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    'الإطار: ${engine.currentTimeframe}',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              NeonCard(
                child: Column(
                  children: [
                    const SectionHeader(title: 'الحساب'),
                    const SizedBox(height: 12),
                    StatRow(
                      label: 'الرصيد',
                      value: formatMoney(engine.balance),
                    ),
                    const SizedBox(height: 8),
                    StatRow(
                      label: 'الأسهم',
                      value: formatMoney(engine.equity),
                    ),
                    const SizedBox(height: 8),
                    StatRow(
                      label: 'السحب',
                      value: formatPercent(engine.drawdownPct),
                      color: engine.drawdownPct > 10
                          ? AppColors.warning
                          : AppColors.neonGreen,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              NeonCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'التبديلات'),
                    const SizedBox(height: 12),
                    ToggleRow(
                      label: 'تداول آلي',
                      value: engine.autoTrade,
                      onChanged: controller.toggleAutoTrade,
                    ),
                    ToggleRow(
                      label: 'وضع المنتصف',
                      value: engine.middleMode,
                      onChanged: controller.toggleMiddle,
                    ),
                    ToggleRow(
                      label: 'القفل الذكي',
                      value: engine.smartLockEnabled,
                      onChanged: controller.toggleSmartLock,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              NeonCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'المدارس'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: engine.schoolsEnabled.entries
                          .map(
                            (e) => FilterChip(
                              selected: e.value,
                              onSelected: (_) {},
                              label: Text(e.key),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              NeonCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Fusion Score'),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: engine.fusionScore / 100,
                      minHeight: 12,
                      backgroundColor: AppColors.surface,
                      color: AppColors.neonGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '${engine.fusionScore.toStringAsFixed(0)}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
                Text(
                  'تعذر تحميل البيانات',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  e.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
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

  Widget _statusPill(String label, bool active, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AppColors.neonGreen.withOpacity(0.2) : AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: active ? AppColors.neonGreen : AppColors.textSecondary,
        ),
      ),
      child: Row(
        children: [
          if (icon != null)
            Icon(
              icon,
              size: 16,
              color: active ? AppColors.neonGreen : AppColors.textSecondary,
            ),
          if (icon != null) const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: active ? AppColors.neonGreen : AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

