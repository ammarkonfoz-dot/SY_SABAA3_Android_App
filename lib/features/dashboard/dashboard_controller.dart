import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/models/engine_state.dart';

class DashboardController extends AutoDisposeAsyncNotifier<EngineState> {
  late ApiClient _api;

  @override
  Future<EngineState> build() async {
    _api = ref.watch(apiClientProvider);
    return _api.fetchEngineState();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _api.fetchEngineState());
  }

  Future<void> toggleAutoTrade(bool enabled) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _api.toggleAutoTrade(enabled);
      return _api.fetchEngineState();
    });
  }

  Future<void> toggleMiddle(bool enabled) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _api.toggleMiddleMode(enabled);
      return _api.fetchEngineState();
    });
  }

  Future<void> toggleSmartLock(bool enabled) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _api.toggleSmartLock(enabled);
      return _api.fetchEngineState();
    });
  }

  Future<void> startEngine() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _api.startEngine();
      return _api.fetchEngineState();
    });
  }

  Future<void> stopEngine() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _api.stopEngine();
      return _api.fetchEngineState();
    });
  }
}

final dashboardControllerProvider =
    AutoDisposeAsyncNotifierProvider<DashboardController, EngineState>(
  DashboardController.new,
);

