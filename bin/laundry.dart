import 'dart:io';

String tanya(String pertanyaan) {
  stdout.write(pertanyaan);
  String? input = stdin.readLineSync();
  if (input == null) exit(0);
  return input.trim();
}

String inputNama() {
  while (true) {
    String nama = tanya('Nama pelanggan: ');
    if (nama.isNotEmpty) {
      return nama;
    }
    print('Nama wajib diisi.');
  }
}

String pilihLayanan() {
  print('\nDaftar layanan:');
  print('1) Cuci kering   Rp5000/kg');
  print('2) Cuci setrika  Rp7000/kg');
  print('3) Bed cover     Rp25000/potong');

  while (true) {
    String pilihan = tanya('Pilih layanan: ');
    if (pilihan == '1' || pilihan == '2' || pilihan == '3') {
      return pilihan;
    }
    print('Pilihan salah.');
  }
}

double inputBerat() {
  while (true) {
    String teks = tanya('Berat (kg): ').replaceAll(',', '.');
    double? berat = double.tryParse(teks);
    if (berat != null && berat.isFinite && berat > 0) {
      return berat;
    }
    print('Input tidak valid.');
  }
}

int inputPotong() {
  while (true) {
    int? potong = int.tryParse(tanya('Jumlah potong: '));
    if (potong != null && potong > 0) {
      return potong;
    }
    print('Input tidak valid.');
  }
}

void tambahPesanan() {
  String nama = inputNama();
  String pilihan = pilihLayanan();

  String layanan;
  int harga;

  if (pilihan == '1') {
    layanan = 'Cuci kering';
    harga = 5000;
  } else if (pilihan == '2') {
    layanan = 'Cuci setrika';
    harga = 7000;
  } else {
    layanan = 'Bed cover';
    harga = 25000;
  }

  num jumlah;
  String satuan;

  if (pilihan == '3') {
    jumlah = inputPotong();
    satuan = 'potong';
  } else {
    jumlah = inputBerat();
    satuan = 'kg';
  }

  int total = (harga * jumlah).round();

  String express = tanya('Express? (y/n): ').toLowerCase();
  if (express == 'y') {
    total = total + 5000;
  }

  print('\n===== NOTA LAUNDRYKU =====');
  print('Nama    : $nama');
  print('Layanan : $layanan');
  print('Jumlah  : $jumlah $satuan');
  print('Express : ${express == 'y' ? 'Ya' : 'Tidak'}');
  print('Total   : Rp$total');
  print('==========================');
}

void main() {
  String pilihan;

  do {
    print('\n=== LAUNDRYKU ===');
    print('1. Tambah pesanan');
    print('2. Lihat semua pesanan');
    print('3. Cari pesanan');
    print('4. Ubah status');
    print('5. Pembayaran');
    print('6. Hapus pesanan');
    print('7. Laporan pemasukan');
    print('0. Keluar');
    pilihan = tanya('Pilih menu: ');

    switch (pilihan) {
      case '1':
        tambahPesanan();
      case '2' || '3' || '4' || '5' || '6' || '7':
        print('Fitur belum tersedia.');
      case '0':
        print('Terima kasih!');
      default:
        print('Pilihan salah.');
    }
  } while (pilihan != '0');
}
