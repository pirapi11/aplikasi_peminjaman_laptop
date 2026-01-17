import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseClientApp {
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://lhirpiuwtwmieljyzdzx.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxoaXJwaXV3dHdtaWVsanl6ZHp4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg1OTkxMzYsImV4cCI6MjA4NDE3NTEzNn0.w-mfvgnmpPBb8vl3e6sHH24sqmK_DLSWZKKbHyu-if8',
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
