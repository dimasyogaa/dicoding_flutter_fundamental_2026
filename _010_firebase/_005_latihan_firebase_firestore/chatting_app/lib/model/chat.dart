// Model Chat merepresentasikan satu pesan chat yang dikirim oleh pengguna.
// Kelas ini digunakan untuk memetakan data JSON dari Firestore menjadi objek Dart.
class Chat {
  // Isi teks pesan yang dikirimkan oleh pengguna.
  final String text;

  // Alamat email pengirim pesan, digunakan untuk mengidentifikasi siapa yang mengirim.
  final String emailSender;

  // Tanggal dan waktu pesan dibuat.
  // Tipe DateTime dipilih agar mudah diolah di sisi Dart (misalnya untuk sorting).
  final DateTime dateCreated;

  // Constructor dengan named parameter yang wajib diisi (required).
  Chat({
    required this.text,
    required this.emailSender,
    required this.dateCreated,
  });

  // Factory constructor untuk mengonversi data JSON (Map<String, dynamic>)
  // yang berasal dari Firestore menjadi objek Chat.
  //
  // Catatan penting:
  // - Field 'text' di Firestore dipetakan ke properti `text`.
  // - Field 'sender' di Firestore dipetakan ke properti `emailSender`.
  // - Field 'dateCreated' di Firestore bertipe Timestamp (bawaan Firestore),
  //   sehingga perlu dipanggil method `.toDate()` untuk mengonversinya ke DateTime.
  factory Chat.fromJson(Map<String, dynamic> map) {
    return Chat(
      text: map['text'] as String,
      emailSender: map['sender'] as String,
      dateCreated: (map['dateCreated']).toDate(),
    );
  }
}
