import 'dart:io';

class EmptyFieldException implements Exception {
  final String field;
  EmptyFieldException(this.field);
  @override
  String toString() => "Field '$field' tidak boleh kosong.";
}

void main() {
  stdout.writeln("=== Program Pengelolaan Data Film (Contoh) ===");

  try {
    stdout.write("Judul film: ");
    String? judul = stdin.readLineSync();
    if (judul == null || judul.trim().isEmpty) throw EmptyFieldException('judul');

    stdout.write("Tahun rilis: ");
    String? th = stdin.readLineSync();
    if (th == null || th.trim().isEmpty) throw EmptyFieldException('tahun rilis');
    int tahun = int.parse(th);
    if (tahun < 1888 || tahun > DateTime.now().year) throw FormatException("Tahun tidak valid");

    stdout.write("Durasi (menit): ");
    String? dur = stdin.readLineSync();
    if (dur == null || dur.trim().isEmpty) throw EmptyFieldException('durasi');
    int durasi = int.parse(dur);
    if (durasi <= 0) throw FormatException("Durasi harus > 0");

    stdout.writeln("\nData film berhasil ditambahkan:");
    stdout.writeln("Judul: $judul");
    stdout.writeln("Tahun: $tahun");
    stdout.writeln("Durasi: $durasi menit");
  } on EmptyFieldException catch (e) {
    stdout.writeln("Input Error: $e");
  } on FormatException catch (e) {
    stdout.writeln("Format Error: ${e.message ?? e.toString()}");
  } catch (e, s) {
    stdout.writeln("Exception umum: $e");
    stdout.writeln("Trace:\n$s");
  } finally {
    stdout.writeln("\nProgram selesai dijalankan.");
  }
}
