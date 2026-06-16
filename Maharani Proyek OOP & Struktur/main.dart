import 'penerima_manfaat.dart';
import 'sistem_antrean_logistik.dart';

void main() {
  SistemAntreanLogistik<String, PenerimaManfaat> hubLogistik = SistemAntreanLogistik<String, PenerimaManfaat>();

  print('===================================================');
  print('    PROSES INSTANSIASI ENTITAS PENERIMA (OOP)       ');
  print('===================================================');

  // Warga mendaftar secara acak (Standar duluan baru Prioritas belakangan)
  PenerimaManfaat p1 = PenerimaStandar('3502081', 'Suroto Kardianto');
  PenerimaManfaat p2 = PenerimaStandar('3502082', 'Rubinatun');
  PenerimaManfaat p3 = PenerimaPrioritas('3502083', 'Siti Jaenab (Lansia)', 'Lansia 75 Tahun');
  PenerimaManfaat p4 = PenerimaPrioritas('3502084', 'Budi Utomo (Disabilitas)', 'Disabilitas Fisik');

  print('\n=== ENTRY DATA MANIFEST KE SISTEM ANTREAN ===');
  hubLogistik.registrasiAntrean(p1.idUnik, p1);
  hubLogistik.registrasiAntrean(p2.idUnik, p2); 
  hubLogistik.registrasiAntrean(p3.idUnik, p3);
  hubLogistik.registrasiAntrean(p4.idUnik, p4);

  hubLogistik.cetakMonitorAntrean();

  print('=== EKSEKUSI PROSEDUR DATA: SORTING ===');
  hubLogistik.urutkanBerdasarkanPrioritas();
  hubLogistik.cetakMonitorAntrean();

  print('=== SIMULASI EKSEKUSI DISTRIBUSI HASIL SORTING (FIFO) ===');
  hubLogistik.salurkanLogistik(); 
  hubLogistik.salurkanLogistik(); 
  hubLogistik.cetakMonitorAntrean();

  print('=== PENGUJIAN FITUR STACK (UNDO ACTION) ===');
  hubLogistik.batalkanDistribusiTerakhir(); 
  hubLogistik.cetakMonitorAntrean();
}