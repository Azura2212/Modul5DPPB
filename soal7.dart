import 'dart:io';

class InvalidCredentialException implements Exception {
  final String message;
  InvalidCredentialException(this.message);
  @override
  String toString() => message;
}

void main() {
  // contoh akun tersimpan (hard-coded)
  const storedUser = 'admin';
  const storedPass = 'passwd123';

  try {
    stdout.write('Username: ');
    String? u = stdin.readLineSync();
    stdout.write('Password: ');
    String? p = stdin.readLineSync();

    if (u == null || p == null) throw InvalidCredentialException('Input kosong');
    final reg = RegExp(r'^[A-Za-z0-9]+$');
    if (!reg.hasMatch(u) || !reg.hasMatch(p)) {
      throw InvalidCredentialException('Username/Password mengandung karakter tidak valid');
    }

    if (u == storedUser && p == storedPass) {
      stdout.writeln('Login sukses. Selamat datang, $u!');
    } else {
      stdout.writeln('Login Failed, Username/Password Salah');
    }
  } on InvalidCredentialException catch (e) {
    stdout.writeln('Input Error: $e');
  } catch (e) {
    stdout.writeln('Error: $e');
  } finally {
    stdout.writeln('Proses login selesai.');
  }
}
