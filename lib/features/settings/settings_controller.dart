import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/models/risk_settings.dart';
import '../../core/providers/base_url_notifier.dart';

class SettingsController extends StateNotifier<AsyncValue<RiskSettings>> {
  SettingsController(this.ref)
      : super(
          AsyncData(
            RiskSettings(
              riskPct: 1,
              maxLot: 1,
              rr: 2,
              dailyDrawdownLimit: 5,
              dailyProfitLock: 3,
            ),
          ),
        );

  final Ref ref;

  Future<void> saveRisk(RiskSettings settings) async {
    state = const AsyncLoading();
    final api = ref.read(apiClientProvider);
    state = await AsyncValue.guard(() => api.updateRisk(settings));
  }

  Future<void> saveBaseUrl(String url) async {
    await ref.read(baseUrlProvider.notifier).setBaseUrl(url);
  }

  Future<bool> testConnection() async {
    final api = ref.read(apiClientProvider);
    try {
      await api.fetchEngineState();
      return true;
    } catch (_) {
      return false;
    }
  }
}

final settingsControllerProvider =
    StateNotifierProvider<SettingsController, AsyncValue<RiskSettings>>(
  (ref) => SettingsController(ref),
);

