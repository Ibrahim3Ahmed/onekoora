import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Cache manager for API responses with TTL (Time To Live)
class CacheManager {
  final SharedPreferences _prefs;
  
  // Default cache duration: 5 minutes for live data, 1 hour for static data
  static const Duration defaultLiveCacheDuration = Duration(minutes: 5);
  static const Duration defaultStaticCacheDuration = Duration(hours: 1);

  CacheManager(this._prefs);

  /// Initialize cache manager
  static Future<CacheManager> init() async {
    final prefs = await SharedPreferences.getInstance();
    return CacheManager(prefs);
  }

  /// Generate cache key
  String _generateKey(String endpoint, Map<String, String>? params) {
    if (params == null || params.isEmpty) {
      return 'cache_$endpoint';
    }
    final sortedParams = Map.fromEntries(
      params.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
    return 'cache_${endpoint}_${json.encode(sortedParams)}';
  }

  /// Get cached data
  Future<Map<String, dynamic>?> get(
    String endpoint, {
    Map<String, String>? params,
  }) async {
    final key = _generateKey(endpoint, params);
    final cachedData = _prefs.getString(key);
    
    if (cachedData == null) return null;

    try {
      final data = json.decode(cachedData) as Map<String, dynamic>;
      final timestamp = data['timestamp'] as int;
      final expiresAt = DateTime.fromMillisecondsSinceEpoch(timestamp);

      // Check if cache has expired
      if (DateTime.now().isAfter(expiresAt)) {
        await _prefs.remove(key);
        return null;
      }

      return data['data'] as Map<String, dynamic>;
    } catch (e) {
      // Invalid cache data, remove it
      await _prefs.remove(key);
      return null;
    }
  }

  /// Set cached data with TTL
  Future<bool> set(
    String endpoint,
    Map<String, dynamic> data, {
    Map<String, String>? params,
    Duration? ttl,
  }) async {
    final key = _generateKey(endpoint, params);
    final cacheDuration = ttl ?? defaultStaticCacheDuration;
    final expiresAt = DateTime.now().add(cacheDuration);

    final cacheData = {
      'timestamp': expiresAt.millisecondsSinceEpoch,
      'data': data,
    };

    return _prefs.setString(key, json.encode(cacheData));
  }

  /// Clear specific cache entry
  Future<bool> clear(String endpoint, {Map<String, String>? params}) async {
    final key = _generateKey(endpoint, params);
    return _prefs.remove(key);
  }

  /// Clear all cache with specific prefix
  Future<bool> clearAll({String? prefix}) async {
    final keys = _prefs.getKeys();
    final keysToRemove = prefix != null
        ? keys.where((k) => k.startsWith('cache_$prefix'))
        : keys.where((k) => k.startsWith('cache_'));

    for (final key in keysToRemove) {
      await _prefs.remove(key);
    }
    return true;
  }

  /// Clear expired cache entries
  Future<int> clearExpired() async {
    final keys = _prefs.getKeys().where((k) => k.startsWith('cache_'));
    int removed = 0;

    for (final key in keys) {
      final cachedData = _prefs.getString(key);
      if (cachedData == null) continue;

      try {
        final data = json.decode(cachedData) as Map<String, dynamic>;
        final timestamp = data['timestamp'] as int;
        final expiresAt = DateTime.fromMillisecondsSinceEpoch(timestamp);

        if (DateTime.now().isAfter(expiresAt)) {
          await _prefs.remove(key);
          removed++;
        }
      } catch (e) {
        // Invalid data, remove it
        await _prefs.remove(key);
        removed++;
      }
    }

    return removed;
  }
}
