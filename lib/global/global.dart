import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:topic_slide_ai/config/supabase_config.dart';
import '../services/local_storage_service.dart';

class Global {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static Future<void> init() async {
    await LocalStorageService.init();
    await Supabase.initialize(
      url: SupabaseConfig.APIURL,
      anonKey: SupabaseConfig.ANONKEY,
    );
  }
}
