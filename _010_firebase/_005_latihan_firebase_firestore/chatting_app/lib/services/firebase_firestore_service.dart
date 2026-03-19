// Import model Chat untuk memetakan data dari Firestore ke objek Dart.
import 'package:chatting_app/model/chat.dart';

// Import package cloud_firestore agar dapat mengakses Firestore SDK.
// Package ini menyediakan kelas-kelas utama seperti FirebaseFirestore,
// CollectionReference, Timestamp, dan snapshot stream.
import 'package:cloud_firestore/cloud_firestore.dart';

// FirebaseFirestoreService bertugas sebagai "perantara" (service layer) antara
// aplikasi Flutter dan database Cloud Firestore.
// Kelas ini TIDAK mengelola state (bukan ChangeNotifier) karena tidak perlu
// menyimpan status; data langsung dari Firestore sudah bersifat real-time via Stream.
class FirebaseFirestoreService {
  // Instance FirebaseFirestore yang akan digunakan di seluruh method kelas ini.
  // Ditandai final karena nilainya hanya di-set satu kali pada constructor.
  final FirebaseFirestore _firebaseFirestore;

  // Constructor menerima parameter opsional FirebaseFirestore.
  // Jika null (tidak diberikan), maka akan menggunakan instance default
  // dari FirebaseFirestore.instance.
  // Operator ??= artinya: "jika firebaseFirestore bernilai null,
  // maka assign FirebaseFirestore.instance ke firebaseFirestore".
  FirebaseFirestoreService(
    FirebaseFirestore? firebaseFirestore,
  ) : _firebaseFirestore = firebaseFirestore ??= FirebaseFirestore.instance;

  // ==========================================
  // Method: sendMessage
  // ==========================================
  // Fungsi untuk mengirim pesan baru ke collection 'messages' di Firestore.
  //
  // Parameter:
  // - text       : Isi teks pesan yang dikirim.
  // - emailSender: Email pengirim pesan (digunakan sebagai identitas).
  // - timestamp  : Waktu pengiriman (opsional). Jika tidak diberikan, default-nya adalah waktu saat ini.
  //
  // Method ini bersifat asynchronous (Future<void>) karena proses pengiriman data
  // ke server Firestore memerlukan waktu (network call).
  Future<void> sendMessage({
    required String text,
    required String emailSender,
    Timestamp? timestamp,
  }) async {
    // Jika timestamp tidak diberikan oleh pemanggil, gunakan waktu saat ini.
    // Operator ??= : "jika null, maka berikan nilai default".
    timestamp ??= Timestamp.now();

    // Menambahkan dokumen baru ke collection 'messages' di Firestore.
    // Method .add() otomatis men-generate ID unik untuk setiap dokumen.
    // Data yang dikirim berupa Map<String, dynamic> dengan tiga field:
    // - 'text'        : isi pesan
    // - 'sender'      : email pengirim
    // - 'dateCreated' : timestamp pembuatan pesan
    await _firebaseFirestore.collection('messages').add({
      'text': text,
      'sender': emailSender,
      'dateCreated': timestamp,
    });
  }

  // ==========================================
  // Method: getMessage
  // ==========================================
  // Fungsi untuk mendapatkan semua pesan chat dari Firestore secara real-time.
  //
  // Return type: Stream<List<Chat>>
  // - Stream artinya data akan terus "mengalir" secara otomatis setiap kali ada
  //   perubahan di collection 'messages' (misalnya pesan baru ditambahkan).
  // - List<Chat> artinya setiap kali ada update, kita menerima daftar lengkap
  //   objek Chat yang sudah diurutkan.
  //
  // Keunggulan menggunakan Stream dibanding Future:
  // - Tidak perlu request berkali-kali (polling).
  // - Data otomatis ter-update secara real-time ketika ada perubahan di Firestore.
  Stream<List<Chat>> getMessage() {
    return _firebaseFirestore
        // Mengakses collection bernama 'messages' di Firestore.
        .collection('messages')
        // Mengurutkan dokumen berdasarkan field 'dateCreated' secara descending (terbaru di atas).
        // Ini penting agar pesan terbaru selalu muncul pertama di ListView yang reverse: true.
        .orderBy('dateCreated', descending: true)
        // .snapshots() mengembalikan Stream<QuerySnapshot>.
        // Setiap kali ada perubahan data di collection, snapshot baru akan dikirimkan.
        .snapshots()
        // .map() digunakan untuk mentransformasi setiap QuerySnapshot yang diterima
        // menjadi List<Chat> agar lebih mudah digunakan di UI.
        .map(
          // event = QuerySnapshot yang berisi seluruh dokumen dari collection.
          // event.docs = List dari setiap dokumen (QueryDocumentSnapshot).
          (event) => event.docs.map(
            (e) {
              // Mengonversi data JSON dari setiap dokumen menjadi objek Chat
              // menggunakan factory constructor Chat.fromJson().
              // e.data() mengembalikan Map<String, dynamic> dari field dokumen.
              final data = Chat.fromJson(e.data());
              return data;
            },
          ).toList(), // Konversi hasil mapping dari Iterable ke List.
        );
  }
}
