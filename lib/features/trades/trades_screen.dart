import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/manual_trade_request.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../shared_widgets/neon_card.dart';
import '../shared_widgets/section_header.dart';
import 'trades_controller.dart';

class TradesScreen extends ConsumerStatefulWidget {
  const TradesScreen({super.key});

  @override
  ConsumerState<TradesScreen> createState() => _TradesScreenState();
}

class _TradesScreenState extends ConsumerState<TradesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();
  final _symbolController = TextEditingController();
  String _timeframe = 'M15';
  String _direction = 'BUY';
  final _entryController = TextEditingController();
  final _slController = TextEditingController();
  final _tp1Controller = TextEditingController();
  final _tp2Controller = TextEditingController();
  final _tp3Controller = TextEditingController();
  final _lotController = TextEditingController(text: '0.1');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _symbolController.dispose();
    _entryController.dispose();
    _slController.dispose();
    _tp1Controller.dispose();
    _tp2Controller.dispose();
    _tp3Controller.dispose();
    _lotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final openTradesState = ref.watch(openTradesControllerProvider);
    final openTradesController = ref.read(openTradesControllerProvider.notifier);
    final submitState = ref.watch(manualTradeControllerProvider);
    final submitController = ref.read(manualTradeControllerProvider.notifier);

    ref.listen<AsyncValue<void>>(manualTradeControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم إرسال الصفقة اليدوية')),
          );
          _formKey.currentState?.reset();
        },
        error: (e, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('خطأ: $e')),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('الصفقات'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'الصفقات المفتوحة'),
            Tab(text: 'إرسال يدوي'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          openTradesState.when(
            data: (trades) => RefreshIndicator(
              onRefresh: openTradesController.refresh,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: trades.length,
                itemBuilder: (context, index) {
                  final trade = trades[index];
                  final isBuy = trade.direction.toUpperCase() == 'BUY';
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: NeonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Chip(
                                label: Text(isBuy ? 'شراء' : 'بيع'),
                                backgroundColor: isBuy
                                    ? AppColors.neonGreen.withOpacity(0.2)
                                    : AppColors.danger.withOpacity(0.2),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                trade.symbol,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'LOT ${trade.lot}',
                                style: const TextStyle(color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text('دخول: ${trade.entry}'),
                              const Spacer(),
                              Text(
                                'ربح: ${trade.profit.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: trade.profit >= 0
                                      ? AppColors.neonGreen
                                      : AppColors.danger,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'بدأت: ${formatDateTime(trade.openTime)}',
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
                    Text(e.toString()),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: openTradesController.refresh,
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: NeonCard(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'إرسال صفقة يدوية'),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _symbolController,
                      decoration: const InputDecoration(labelText: 'الرمز'),
                      validator: (v) => v == null || v.isEmpty ? 'أدخل الرمز' : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _timeframe,
                      decoration: const InputDecoration(labelText: 'الإطار الزمني'),
                      items: const [
                        'M5',
                        'M15',
                        'M30',
                        'H1',
                        'H4',
                        'D1',
                      ]
                          .map((tf) => DropdownMenuItem(
                                value: tf,
                                child: Text(tf),
                              ))
                          .toList(),
                      onChanged: (val) => setState(() => _timeframe = val ?? 'M15'),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _direction,
                      decoration: const InputDecoration(labelText: 'الاتجاه'),
                      items: const [
                        DropdownMenuItem(value: 'BUY', child: Text('BUY')),
                        DropdownMenuItem(value: 'SELL', child: Text('SELL')),
                      ],
                      onChanged: (val) => setState(() => _direction = val ?? 'BUY'),
                    ),
                    const SizedBox(height: 12),
                    _numberField(_entryController, 'الدخول'),
                    const SizedBox(height: 12),
                    _numberField(_slController, 'وقف الخسارة'),
                    const SizedBox(height: 12),
                    _numberField(_tp1Controller, 'الهدف 1'),
                    const SizedBox(height: 12),
                    _numberField(_tp2Controller, 'الهدف 2'),
                    const SizedBox(height: 12),
                    _numberField(_tp3Controller, 'الهدف 3'),
                    const SizedBox(height: 12),
                    _numberField(_lotController, 'حجم اللوت'),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: submitState.isLoading ? null : () => _submit(submitController),
                        child: submitState.isLoading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('إرسال'),
                      ),
                    ),
                  ],
                ),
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

  Future<void> _submit(ManualTradeController controller) async {
    if (!_formKey.currentState!.validate()) return;
    final request = ManualTradeRequest(
      symbol: _symbolController.text.trim(),
      timeframe: _timeframe,
      direction: _direction,
      lot: double.tryParse(_lotController.text) ?? 0,
      entry: double.tryParse(_entryController.text) ?? 0,
      sl: double.tryParse(_slController.text) ?? 0,
      tp1: double.tryParse(_tp1Controller.text) ?? 0,
      tp2: double.tryParse(_tp2Controller.text) ?? 0,
      tp3: double.tryParse(_tp3Controller.text) ?? 0,
    );
    await controller.submit(request);
  }
}

