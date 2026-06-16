import 'status_logistik.dart';

abstract class PenerimaManfaat {
  // Atribut diisolasi secara private (_)
  String _idUnik; // Bertindak sebagai KEY (Contoh: NIK Kepala Keluarga atau Nomor KK)
  String _namaLengkap; // Nama Kepala Keluarga / Perwakilan
  StatusLogistik status;

  PenerimaManfaat(this._idUnik, this._namaLengkap) : status = StatusLogistik.MENUNGGU;

  // Getter resmi untuk mengakses properti terenkapsulasi
  String get idUnik => _idUnik;
  String get namaLengkap => _namaLengkap;

  // Polimorfisme: Method abstrak untuk alokasi jenis komoditas logistik
  String alokasiKomoditas();

  void cetakManifest() {
    print('[$_idUnik] $_namaLengkap | Status Manifes: ${status.name}');
  }
}

// Subclass Penerima Prioritas (Misal: Keluarga dengan Lansia/Balita/Disabilitas)
class PenerimaPrioritas extends PenerimaManfaat {
  String indikatorMedis; // Contoh: "Lansia", "Disabilitas"
  
  PenerimaPrioritas(String idUnik, String nama, this.indikatorMedis) : super(idUnik, nama);

  // Overriding Method (Polymorphism)
  @override
  String alokasiKomoditas() {
    return 'Paket Komoditas Nutrisi Khusus + Suplemen ($indikatorMedis)';
  }
}

// Subclass Penerima Standar
class PenerimaStandar extends PenerimaManfaat {
  PenerimaStandar(String idUnik, String nama) : super(idUnik, nama);

  // Overriding Method (Polymorphism)
  @override
  String alokasiKomoditas() {
    return 'Paket Sembako Standar Daerah (Beras, Minyak, Gula)';
  }
}