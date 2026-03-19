// Import model Chat yang merepresentasikan satu pesan chat dari Firestore.
import 'package:chatting_app/model/chat.dart';

// Import model Profile untuk mendapatkan data pengguna yang sedang login (email).
import 'package:chatting_app/model/profile.dart';

// Import provider autentikasi untuk mengakses data profil pengguna yang sedang login.
import 'package:chatting_app/provider/firebase_auth_provider.dart';

// Import provider shared preferences untuk mengelola status login lokal (token).
import 'package:chatting_app/provider/shared_preference_provider.dart';

// Import service Firestore untuk operasi kirim dan terima pesan dari Firestore.
import 'package:chatting_app/services/firebase_firestore_service.dart';

// Import enum status autentikasi untuk menentukan tampilan UI sesuai status (signingOut, dll).
import 'package:chatting_app/static/firebase_auth_status.dart';

// Import enum route halaman untuk navigasi antar layar.
import 'package:chatting_app/static/screen_route.dart';

// Import widget kustom MessageBubble untuk menampilkan gelembung pesan chat.
import 'package:chatting_app/widgets/message_bubble_widget.dart';

// Import package Flutter untuk membangun UI.
import 'package:flutter/material.dart';

// Import package Provider untuk state management dan dependency injection.
import 'package:provider/provider.dart';

// ==========================================
// ChatScreen: Halaman utama untuk fitur chatting.
// ==========================================
// Menggunakan StatefulWidget karena terdapat state lokal yang berubah
// (controller teks, profil pengguna, dan interaksi dengan Firestore).
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // Controller untuk mengelola input teks pada TextField (kolom ketik pesan).
  // Digunakan untuk membaca dan mengosongkan isi teks setelah pesan dikirim.
  final _contentController = TextEditingController();

  // Padding standar yang digunakan di beberapa tempat pada layout halaman ini.
  final _padding = const EdgeInsets.symmetric(vertical: 4, horizontal: 8);

  // Menyimpan data profil pengguna yang sedang login.
  // Dideklarasikan sebagai "late" karena nilainya baru diisi di initState().
  // Nullable (Profile?) karena mungkin saja profil belum tersedia.
  late final Profile? profile;

  @override
  void initState() {
    super.initState();

    // Mengambil data profil pengguna dari FirebaseAuthProvider saat widget pertama kali dibuat.
    // context.read<T>() hanya membaca sekali (tanpa mendengarkan perubahan),
    // karena profil tidak akan berubah selama di halaman chat.
    profile = context.read<FirebaseAuthProvider>().profile;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ==========================================
      // AppBar: Bagian atas halaman dengan judul dan tombol Logout.
      // ==========================================
      appBar: AppBar(
        title: const Text('Chat Room'),
        actions: [
          // Consumer memantau perubahan state pada FirebaseAuthProvider secara real-time.
          // Digunakan di sini untuk menampilkan loading saat proses logout sedang berjalan.
          Consumer<FirebaseAuthProvider>(
            builder: (context, value, child) {
              return switch (value.authStatus) {
                // Jika status sedang 'signingOut', tampilkan indikator loading berputar.
                FirebaseAuthStatus.signingOut => const Center(
                    child: CircularProgressIndicator(),
                  ),
                // Untuk semua status lainnya (idle, authenticated, dll),
                // tampilkan tombol close (ikon X) sebagai tombol Logout.
                _ => IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: 'Logout',
                    onPressed: () => _tapToSignOut(),
                  ),
              };
            },
          ),
        ],
      ),

      // ==========================================
      // Body: Area utama halaman yang berisi daftar chat dan input pesan.
      // ==========================================
      body: Padding(
        padding: _padding,
        child: Column(
          children: [
            // ==========================================
            // Bagian 1: Daftar Pesan Chat (Real-Time dari Firestore)
            // ==========================================
            // Expanded agar area chat mengisi seluruh ruang yang tersedia
            // di antara AppBar dan input teks di bagian bawah.
            Expanded(
              // StreamProvider "mendengarkan" perubahan data secara real-time dari Stream.
              // Setiap kali ada pesan baru di Firestore, StreamProvider otomatis
              // memperbarui widget di bawahnya tanpa perlu memanggil setState() manual.
              //
              // Tipe generic <List<Chat>> berarti data yang dipancarkan oleh stream
              // adalah daftar objek Chat.
              child: StreamProvider<List<Chat>>(
                // create: Menghubungkan stream dari FirebaseFirestoreService.getMessage()
                // agar widget ini terus menerima data terbaru dari Firestore.
                create: (context) => context.read<FirebaseFirestoreService>().getMessage(),

                // initialData: Data awal sebelum stream pertama kali mengirimkan data.
                // Kita berikan list kosong agar tidak terjadi error saat build pertama.
                initialData: const <Chat>[],

                // catchError: Menangani error yang terjadi pada stream (misal: masalah koneksi).
                // Jika error, cetak ke console dan kembalikan list kosong agar UI tidak crash.
                catchError: (context, error) {
                  debugPrint("error: $error");
                  return [];
                },

                // builder: Membangun UI berdasarkan data yang diterima dari stream.
                builder: (context, child) {
                  // Mengambil data List<Chat> terbaru yang diberikan oleh StreamProvider.
                  // Provider.of<T>(context) akan memicu rebuild ketika data berubah.
                  final chats = Provider.of<List<Chat>>(context);

                  // Conditional rendering:
                  // - Jika daftar chat kosong, tampilkan teks "Empty List" di tengah layar.
                  // - Jika ada data, tampilkan ListView.builder.
                  return chats.isEmpty
                      ? const Center(
                          child: Text("Empty List"),
                        )
                      : ListView.builder(
                          // reverse: true membuat ListView memulai rendering dari bawah ke atas.
                          // Ini adalah pola umum pada aplikasi chat: pesan terbaru ada di bawah.
                          reverse: true,

                          // Jumlah item yang akan ditampilkan = jumlah pesan chat.
                          itemCount: chats.length,

                          // itemBuilder: Membangun setiap item pesan chat.
                          itemBuilder: (context, index) {
                            final chat = chats[index];

                            // Menggunakan widget kustom MessageBubble untuk menampilkan
                            // setiap pesan dalam bentuk gelembung (bubble).
                            return MessageBubble(
                              content: chat.text,          // Isi pesan
                              sender: chat.emailSender,    // Email pengirim
                              // isMyChat: menentukan apakah pesan ini milik kita.
                              // Jika email pengirim sama dengan email profil yang login,
                              // maka bubble akan ditampilkan di sisi kanan (pesan sendiri).
                              isMyChat: chat.emailSender == profile?.email,
                            );
                          },
                        );
                },
              ),
            ),

            // Jarak antara area chat dan area input pesan.
            const SizedBox(height: 8),

            // ==========================================
            // Bagian 2: Area Input Pesan (TextField + Tombol Kirim)
            // ==========================================
            Row(
              // Menempatkan elemen-elemen di bagian bawah baris (berguna jika TextField
              // membesar saat mengetik multiline, tombol kirim tetap di bawah).
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // TextField yang mengisi seluruh lebar sisa (setelah tombol kirim).
                Expanded(
                  child: TextField(
                    // Menghubungkan controller untuk membaca/mengatur teks input.
                    controller: _contentController,

                    // Tipe keyboard multiline agar mendukung baris baru (enter).
                    keyboardType: TextInputType.multiline,

                    // Minimal 1 baris, maksimal 4 baris sebelum scroll.
                    minLines: 1,
                    maxLines: 4,

                    // Dekorasi: padding dan border berbentuk kotak.
                    decoration: InputDecoration(
                      contentPadding: _padding,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),

                // Jarak antara TextField dan tombol kirim.
                const SizedBox(width: 4),

                // Tombol kirim pesan dengan bentuk lingkaran dan warna primary.
                DecoratedBox(
                  decoration: ShapeDecoration(
                    // Warna latar belakang tombol mengikuti tema primary (deepPurple).
                    color: Theme.of(context).colorScheme.primary,
                    // Bentuk lingkaran untuk tombol.
                    shape: const CircleBorder(),
                  ),
                  child: IconButton(
                    // Ikon panah kirim.
                    icon: const Icon(Icons.send),
                    // Warna ikon mengikuti warna kontras tema (putih di atas deepPurple).
                    color: Theme.of(context).colorScheme.onPrimary,
                    // Ketika ditekan, panggil fungsi _sendMessage().
                    onPressed: () => _sendMessage(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Fungsi: _tapToSignOut
  // ==========================================
  // Menangani proses logout pengguna.
  // Langkah-langkah:
  // 1. Panggil Firebase untuk sign out.
  // 2. Hapus token/status login lokal dari SharedPreferences.
  // 3. Navigasi kembali ke halaman Login.
  // 4. Tampilkan SnackBar dengan pesan hasil logout.
  void _tapToSignOut() async {
    // Mengambil referensi provider dan navigator sebelum operasi async,
    // karena setelah async context mungkin sudah tidak valid lagi.
    final sharedPreferenceProvider = context.read<SharedPreferenceProvider>();
    final firebaseAuthProvider = context.read<FirebaseAuthProvider>();
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // Memanggil API Provider untuk meminta Firebase memutuskan sesi saat ini.
    await firebaseAuthProvider.signOutUser().then((value) async {
      // Jika Firebase SDK SignOut selesai, hapus data login lokal di device.
      await sharedPreferenceProvider.logout();

      // Kemudian paksa pindah layar ke halaman Login dan hancurkan routing ChatScreen.
      navigator.pushReplacementNamed(
        ScreenRoute.login.name,
      );
    }).whenComplete(() {
      // Ditampilkan apapun hasil eksekusi (berhasil / gagal).
      // Menampilkan pop up notifikasi SnackBar di bagian bawah layar.
      scaffoldMessenger.showSnackBar(SnackBar(
        content: Text(firebaseAuthProvider.message ?? ""),
      ));
    });
  }

  // ==========================================
  // Fungsi: _sendMessage
  // ==========================================
  // Menangani pengiriman pesan baru ke Firestore.
  // Langkah-langkah:
  // 1. Ambil referensi service Firestore dari Provider.
  // 2. Ambil email pengirim dari profil yang sedang login.
  // 3. Baca isi teks dari TextField.
  // 4. Jika teks tidak kosong, kirim pesan ke Firestore dan kosongkan TextField.
  void _sendMessage() async {
    // Mengambil instance FirebaseFirestoreService dari Provider.
    final service = context.read<FirebaseFirestoreService>();

    // Mengambil email pengguna yang sedang login.
    // Menggunakan operator `!` (bang) karena kita yakin profil dan email tidak null
    // (pengguna sudah login saat sampai ke halaman ini).
    final email = profile!.email!;

    // Membaca isi teks yang diketik pengguna di TextField.
    final content = _contentController.text;

    // Validasi: Hanya kirim pesan jika konten tidak kosong.
    if (content.isNotEmpty) {
      // Panggil method sendMessage di service untuk menyimpan pesan ke Firestore.
      await service.sendMessage(text: content, emailSender: email);

      // Setelah pesan berhasil dikirim, kosongkan kolom teks input.
      _contentController.clear();
    }
  }
}
