import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/env_config.dart';

class SupabaseService {
  SupabaseService._();

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: EnvConfig.supabaseUrl,
        publishableKey: EnvConfig.supabaseAnonKey,
      );
      debugPrint('SupabaseService: connected to ${EnvConfig.supabaseUrl}');
    } catch (error) {
      debugPrint('SupabaseService: connection failed - $error');
    }
  }
}
