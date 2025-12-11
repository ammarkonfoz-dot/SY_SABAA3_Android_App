import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/engine_state.dart';
import '../models/manual_trade_request.dart';
import '../models/open_trade.dart';
import '../models/risk_settings.dart';
import '../models/trade_signal.dart';
import '../providers/base_url_notifier.dart';
import 'api_exceptions.dart';

class ApiClient {
  ApiClient(String baseUrl)
      : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 15),
            contentType: 'application/json',
          ),
        );

  final Dio _dio;

  Future<EngineState> fetchEngineState() async {
    final response = await _safeRequest(() => _dio.get('/dashboard/live_state'));
    return EngineState.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<OpenTrade>> fetchOpenTrades() async {
    final response = await _safeRequest(() => _dio.get('/open_trades.json'));
    final list = (response.data as List).cast<Map<String, dynamic>>();
    return list.map(OpenTrade.fromJson).toList();
  }

  Future<List<TradeSignal>> fetchSignals() async {
    final response = await _safeRequest(() => _dio.get('/signals.json'));
    final list = (response.data as List).cast<Map<String, dynamic>>();
    return list.map(TradeSignal.fromJson).toList();
  }

  Future<void> startEngine() async {
    await _safeRequest(() => _dio.post('/engine/start'));
  }

  Future<void> stopEngine() async {
    await _safeRequest(() => _dio.post('/engine/stop'));
  }

  Future<void> toggleAutoTrade(bool enabled) async {
    await _safeRequest(() => _dio.post('/autotrade/toggle', data: {'enabled': enabled}));
  }

  Future<void> toggleMiddleMode(bool enabled) async {
    await _safeRequest(() => _dio.post('/toggle/middle', data: {'enabled': enabled}));
  }

  Future<void> toggleSmartLock(bool enabled) async {
    await _safeRequest(() => _dio.post('/smartlock/toggle', data: {'enabled': enabled}));
  }

  Future<RiskSettings> updateRisk(RiskSettings settings) async {
    final response =
        await _safeRequest(() => _dio.post('/risk/update', data: settings.toJson()));
    return RiskSettings.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> submitManualTrade(ManualTradeRequest request) async {
    await _safeRequest(() => _dio.post('/trade/manual', data: request.toJson()));
  }

  Future<Response<dynamic>> _safeRequest(
    Future<Response<dynamic>> Function() action,
  ) async {
    try {
      return await action();
    } on DioException catch (e) {
      final message =
          e.response?.data is Map && (e.response?.data['message'] != null)
              ? e.response?.data['message'].toString()
              : e.message ?? 'خطأ غير متوقع';
      throw ApiException(message, statusCode: e.response?.statusCode);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  final baseUrl = ref.watch(baseUrlProvider);
  return ApiClient(baseUrl);
});

