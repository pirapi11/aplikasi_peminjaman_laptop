class AlatModel {
  final String id;
  final String kode;
  final String nama;
  final String kategori;
  final String kondisi;
  final String status;
  final String? fotoUrl;

  AlatModel({
    required this.id,
    required this.kode,
    required this.nama,
    required this.kategori,
    required this.kondisi,
    required this.status,
    this.fotoUrl,
  });

  factory AlatModel.fromJson(Map<String, dynamic> json) {
    return AlatModel(
      id: json['id'],
      kode: json['kode'],
      nama: json['nama'],
      kategori: json['kategori'],
      kondisi: json['kondisi'],
      status: json['status'],
      fotoUrl: json['foto_url'],
    );
  }
}
