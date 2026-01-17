import '../datasources/alat_remote_datasource.dart';
import '../models/alat_model.dart';

class AlatRepositoryImpl {
  final AlatRemoteDataSource remoteDataSource;

  AlatRepositoryImpl(this.remoteDataSource);

  Future<List<AlatModel>> getAlat() {
    return remoteDataSource.getAlat();
  }
}
