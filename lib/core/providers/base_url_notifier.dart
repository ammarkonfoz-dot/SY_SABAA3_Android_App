import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _baseUrlKey = 'base_url';
const defaultBaseUrl = 'https://MY_ENGINE_DOMAIN.com';

class BaseUrlNotifier extends StateNotifier<String> {
  BaseUrlNotifier() : super(defaultBaseUrl) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_baseUrlKey);
    if (saved != null && saved.isNotEmpty) {
      state = saved;
    }
  }

  Future<void> setBaseUrl(String url) async {
    state = url;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_baseUrlKey, url);
  }
}

final baseUrlProvider =
    StateNotifierProvider<BaseUrlNotifier, String>((ref) => BaseUrlNotifier());

