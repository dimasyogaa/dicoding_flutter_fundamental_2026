import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class FileService {
  // mendapatkan path file
  Future<String> getFilePath(String filename) async {
    final directory = await getApplicationDocumentsDirectory();
    final prefixDirectory = directory.path;
    final absolutePath = path.join(prefixDirectory, filename);
    return absolutePath;
  }

  // menulis file
  Future<void> writeFile(String filename, String contents) async {
    try {
      final filePath = await getFilePath(filename);
      final file = File(filePath);
      await file.writeAsString(contents);
    } catch (e) {
      throw Exception("The file failed to be created");
    }
  }

  // membaca file
  Future<String> readFile(String filename) async {
    try {
      final filePath = await getFilePath(filename);
      final file = File(filePath);

      String contents = await file.readAsString();

      return contents;
    } catch (e) {
      throw Exception("The file failed to be read");
    }
  }

  // mengakses seluruh berkas yang tersedia dalam direktori dan untuk mengembalikan daftar nama file yang ada dalam direktori.
  Future<List<String>> getFilesInDirectory() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final files = directory.listSync().toList().where(
        (file) => file.path.endsWith('.txt'),
      );
      final filesName = files
          .map((file) => path.split(file.path).last)
          .toList();
      return filesName;
    } catch (e) {
      throw Exception("Cannot read the entire file");
    }
  }
}
