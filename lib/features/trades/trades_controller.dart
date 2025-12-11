import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/models/manual_trade_request.dart';
import '../../core/models/open_trade.dart';

class OpenTradesController extends AutoDisposeAsyncNotifier<List<OpenTrade>> {
  @override
  Future<List<OpenTrade>> build() async {
    final api = ref.watch(apiClientProvider);
    return api.fetchOpenTrades();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final api = ref.read(apiClientProvider);
    state = await AsyncValue.guard(() => api.fetchOpenTrades());
  }
}

final openTradesControllerProvider =
    AutoDisposeAsyncNotifierProvider<OpenTradesController, List<OpenTrade>>(
  OpenTradesController.new,
);

class ManualTradeController extends StateNotifier<AsyncValue<void>> {
  ManualTradeController(this.ref) : super(const AsyncData(null));

  final Ref ref;

  Future<void> submit(ManualTradeRequest request) async {
    state = const AsyncLoading();
    final api = ref.read(apiClientProvider);
    state = await AsyncValue.guard(() => api.submitManualTrade(request));
  }
}

final manualTradeControllerProvider =
    StateNotifierProvider<ManualTradeController, AsyncValue<void>>(
  (ref) => ManualTradeController(ref),
);

