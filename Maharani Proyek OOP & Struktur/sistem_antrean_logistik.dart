import 'penerima_manfaat.dart';
import 'status_logistik.dart';

class SistemAntreanLogistik<K, T extends PenerimaManfaat>  {
  // 1. MAP & QUEUE (Existing Data Structures)
  final Map<K, T> _storageMap = {};
  final List<K> _indexOrder = [];

  // 2. STACK (Struktur Data Ketiga - Untuk Fitur Undo)
  final List<T> _historyStack = [];

  // Operasi Enqueue Berbasis Kunci (Mencegah Antrean Ganda)
  void registrasiAntrean(K key, T penerima) {
    if (_storageMap.containsKey(key)) {
      print('Gagal: ID Unik [$key] atas nama ${penerima.namaLengkap} sudah terdaftar di manifes!');
      return;
    }

    _storageMap[key] = penerima; 
    _indexOrder.add(key);        
    print('Data Berhasil Diregistrasi: ${penerima.namaLengkap} (ID: $key)');
  }

  // ==================== REPLACEMENT: STRUKTUR/ALGORITMA SORTING ====================
  // 3. FITUR SORTING: Mengurutkan antrean agar 'PenerimaPrioritas' otomatis bergeser ke depan
  void urutkanBerdasarkanPrioritas() {
    print('\n[Aksi Fitur SORTING] Mengurutkan antrean berdasarkan skala prioritas (PenerimaPrioritas didahulukan)...');
    
    if (_indexOrder.length <= 1) return;

    // Menggunakan algoritma Bubble Sort sederhana untuk mengurutkan indeks order berdasarkan tipe data objek di Map
    for (int i = 0; i < _indexOrder.length - 1; i++) {
      for (int j = 0; j < _indexOrder.length - i - 1; j++) {
        
        K keyA = _indexOrder[j];
        K keyB = _indexOrder[j + 1];
        
        T dataA = _storageMap[keyA]!;
        T dataB = _storageMap[keyB]!;

        // Aturan Sorting: Jika dataA adalah PenerimaStandar dan dataB adalah PenerimaPrioritas, tukar posisinya!
        if (dataA is PenerimaStandar && dataB is PenerimaPrioritas) {
          K temp = _indexOrder[j];
          _indexOrder[j] = _indexOrder[j + 1];
          _indexOrder[j + 1] = temp;
        }
      }
    }
    print('Sorting Selesai! Antrean berhasil diatur ulang berdasarkan urgensi.');
  }
  // =================================================================================

  // Operasi Dequeue Berbasis FIFO
  void salurkanLogistik() {
    if (_indexOrder.isEmpty) {
      print('Pemberitahuan: Antrean kosong. Seluruh logistik telah terdistribusi.');
      return;
    }

    K keyTerdepan = _indexOrder.removeAt(0);
    T penerimaSekarang = _storageMap[keyTerdepan]!;

    print('\n==================================================');
    print('DISPATCH LOGISTIK: ID [$keyTerdepan] - ${penerimaSekarang.namaLengkap}');
    print('Alokasi Muatan  : ${penerimaSekarang.alokasiKomoditas()}');
    
    penerimaSekarang.status = StatusLogistik.SUDAH_DISALURKAN;
    
    // PUSH TO STACK
    _historyStack.add(penerimaSekarang);

    _storageMap.remove(keyTerdepan); 
    print('STATUS MONITOR  : Distribusi Sukses. (Tersimpan di Log Stack)');
    print('==================================================');
  }

  // Operasi Fungsi STACK: Undo/Batalkan Distribusi Terakhir (LIFO)
  void batalkanDistribusiTerakhir() {
    print('\n[Aksi Fitur STACK] Membatalkan penyaluran terakhir (Undo)...');
    if (_historyStack.isEmpty) {
      print('Gagal Undo: Belum ada riwayat distribusi yang dapat dibatalkan.');
      return;
    }

    // POP FROM STACK
    T penerimaTerakhir = _historyStack.removeLast();
    K key = penerimaTerakhir.idUnik as K;

    penerimaTerakhir.status = StatusLogistik.MENUNGGU;
    _storageMap[key] = penerimaTerakhir;
    _indexOrder.insert(0, key); 

    print('Undo Sukses! Distribusi untuk [${penerimaTerakhir.namaLengkap}] dibatalkan.');
  }

  // Fitur Unggulan Key-Based: Verifikasi Integritas Data Instan Tanpa Looping O(n)
  void lacakStatusKunci(K key) {
    print('\n[Pemindaian Sistem] Memeriksa ID Unik: $key ...');
    if (_storageMap.containsKey(key)) {
      T penerima = _storageMap[key]!;
      print('Hasil: Data Ditemukan aktif dalam antrean pemrosesan.');
      penerima.cetakManifest();
    } else {
      print('Hasil: ID tidak ditemukan di antrean aktif.');
    }
  }

  // Representasi Visual Monitor Operator
  void cetakMonitorAntrean() {
    print('\n--- MONITOR MONITOR ANTREAN LOGISTIK AKTIF ---');
    if (_indexOrder.isEmpty) {
      print('Antrean Kosong / Bersih.');
    } else {
      int urutan = 1;
      for (var key in _indexOrder) {
        var penerima = _storageMap[key]!;
        // Menampilkan tipe kelas (PenerimaPrioritas / PenerimaStandar) untuk membuktikan efek sorting
        print('$urutan. Key-ID: $key | Entitas: ${penerima.namaLengkap} [${penerima.runtimeType}]');
        urutan++;
      }
    }
    print('----------------------------------------------\n');
  }
}