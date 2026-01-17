import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/alat_model.dart';
import '../../../core/supabase/supabase_client.dart';

abstract class AlatRemoteDataSource {
  Future<List<AlatModel>> getAlat();
}

class AlatRemoteDataSourceImpl implements AlatRemoteDataSource {
  final SupabaseClient _client = SupabaseClientApp.client;

  @override
  Future<List<AlatModel>> getAlat() async {
    final response = await _client
        .from('alat')
        .select()
        .order('created_at', ascending: false);

    return response
        .map<AlatModel>((json) => AlatModel.fromJson(json))
        .toList();
  }
}
