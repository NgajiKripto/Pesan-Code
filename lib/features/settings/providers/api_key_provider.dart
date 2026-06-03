import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pesan_code/core/constants/ai_providers.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

class ApiKeyNotifier extends StateNotifier<Map<String, String>> {
  final FlutterSecureStorage _storage;

  ApiKeyNotifier(this._storage) : super({}) {
    _loadKeys();
  }

  Future<void> _loadKeys() async {
    final Map<String, String> loadedKeys = {};
    for (final provider in availableProviders) {
      final key = await _storage.read(key: '${provider.id}_api_key');
      if (key != null && key.isNotEmpty) {
        loadedKeys[provider.id] = key;
      }
    }
    state = loadedKeys;
  }

  Future<void> saveApiKey(String providerId, String apiKey) async {
    await _storage.write(key: '${providerId}_api_key', value: apiKey);
    state = {
      ...state,
      providerId: apiKey,
    };
  }

  Future<void> deleteApiKey(String providerId) async {
    await _storage.delete(key: '${providerId}_api_key');
    final newState = Map<String, String>.from(state);
    newState.remove(providerId);
    state = newState;
  }

  String? getApiKey(String providerId) {
    return state[providerId];
  }
}

final apiKeyProvider = StateNotifierProvider<ApiKeyNotifier, Map<String, String>>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return ApiKeyNotifier(storage);
});
