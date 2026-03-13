import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class HttpService {
  final http.Client _client;

  HttpService({
    http.Client? client,
  }) : _client = client ?? http.Client();

  // Mengunduh berkas gambar dari URL lalu menyimpannya di penyimpanan lokal (perangkat).
  // Digunakan untuk menampilkan gambar notifikasi via local image (direktori path).
  // Cara ini diwajibkan untuk platform iOS karena iOS membutuhkan argumen file path (lokasi berkas).
  Future<String> downloadAndSaveFile(String url, String fileName) async {
    final bytes = await getByteArrayFromUrl(url);

    final Directory directory = await getApplicationDocumentsDirectory();
    final String filePath = '${directory.path}/$fileName';
    final File file = File(filePath);
    await file.writeAsBytes(bytes);
    return filePath;
  }

  // Mengunduh respons berupa berkas teks murni dari URL.
  Future<String> getDataFromUrl(String url) async {
    final response = await _client.get(Uri.parse(url));
    return response.body;
  }

  // Mengunduh data berkas (seperti gambar) murni dalam wujud array byte dari URL.
  // Cara ini bisa jadi alternatif untuk platform Android agar menampilkan gambar secara langsung (langsung merender dari URL).
  Future<Uint8List> getByteArrayFromUrl(String url) async {
    final response = await _client.get(Uri.parse(url));
    return response.bodyBytes;
  }

  // Mengunduh respon byte gambar lalu mengonversinya menjadi format string teks yang dikodekan (base64).
  // Alternatif lain juga khusus bagi Android agar dapat menyematkan gambar tanpa perlu file terpisah.
  Future<String> getBase64FromUrl(String url) async {
    final bytes = await getByteArrayFromUrl(url);
    return base64Encode(bytes);
  }
}
