import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/models/trade_signal.dart';

class SignalsController extends AutoDisposeAsyncNotifier<List<TradeSignal>> {
  @override
  Future<List<TradeSignal>> build() async {
    final api = ref.watch(apiClientProvider);
    return api.fetchSignals();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final api = ref.read(apiClientProvider);
    state = await AsyncValue.guard(() => api.fetchSignals());
  }
}

final signalsControllerProvider =
    AutoDisposeAsyncNotifierProvider<SignalsController, List<TradeSignal>>(
  SignalsController.new,
);

