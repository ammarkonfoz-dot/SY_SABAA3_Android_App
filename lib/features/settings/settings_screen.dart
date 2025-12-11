import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/risk_settings.dart';
import '../../core/providers/base_url_notifier.dart';
import '../../core/theme/app_theme.dart';
import '../shared_widgets/neon_card.dart';
import '../shared_widgets/section_header.dart';
import 'settings_controller.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _riskFormKey = GlobalKey<FormState>();
  final _baseUrlController = TextEditingController();
  final _riskPctController = TextEditingController(text: '1');
  final _maxLotController = TextEditingController(text: '1');
  final _rrController = TextEditingController(text: '2');
  final _drawdownController = TextEditingController(text: '5');
  final _profitLockController = TextEditingController(text: '3');

  @override
  void initState() {
    super.initState();
    final baseUrl = ref.read(baseUrlProvider);
    _baseUrlController.text = baseUrl;
  }

  @override
  void dispose() {
    _baseUrlController.dispose();
    _riskPctController.dispose();
    _maxLotController.dispose();
    _rrController.dispose();
    _drawdownController.dispose();
    _profitLockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final riskState = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);

    ref.listen<AsyncValue<RiskSettings>>(settingsControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (_) => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم حفظ الإعدادات بنجاح')),
        ),
        error: (e, _) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ: $e')),
        ),
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NeonCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'عنوان الخادم'),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _baseUrlController,
                  decoration: const InputDecoration(
                    labelText: 'Base URL',
                    hintText: 'https://example.com',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          await controller.saveBaseUrl(_baseUrlController.text.trim());
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('تم حفظ العنوان')),
                            );
                          }
                        },
                        child: const Text('حفظ العنوان'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final ok = await controller.testConnection();
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(ok ? 'الاتصال ناجح' : 'فشل الاتصال'),
                            ),
                          );
                        },
                        child: const Text('اختبار الاتصال'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          NeonCard(
            child: Form(
              key: _riskFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'إعدادات المخاطرة'),
                  const SizedBox(height: 12),
                  _numberField(_riskPctController, 'نسبة المخاطرة %'),
                  const SizedBox(height: 12),
                  _numberField(_maxLotController, 'أقصى لوت'),
                  const SizedBox(height: 12),
                  _numberField(_rrController, 'RR'),
                  const SizedBox(height: 12),
                  _numberField(_drawdownController, 'حد السحب اليومي %'),
                  const SizedBox(height: 12),
                  _numberField(_profitLockController, 'قفل الربح اليومي %'),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: riskState.isLoading
                          ? null
                          : () {
                              if (_riskFormKey.currentState?.validate() ?? false) {
                                final risk = RiskSettings(
                                  riskPct: double.tryParse(_riskPctController.text) ?? 0,
                                  maxLot: double.tryParse(_maxLotController.text) ?? 0,
                                  rr: double.tryParse(_rrController.text) ?? 0,
                                  dailyDrawdownLimit:
                                      double.tryParse(_drawdownController.text) ?? 0,
                                  dailyProfitLock:
                                      double.tryParse(_profitLockController.text) ?? 0,
                                );
                                controller.saveRisk(risk);
                              }
                            },
                      child: riskState.isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('حفظ الإعدادات'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label),
      validator: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
    );
  }
}

