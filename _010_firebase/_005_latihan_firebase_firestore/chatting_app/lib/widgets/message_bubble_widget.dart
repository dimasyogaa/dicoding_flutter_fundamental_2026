// Import package Flutter untuk membangun komponen UI.
import 'package:flutter/material.dart';

// ==========================================
// MessageBubble: Widget kustom untuk menampilkan satu gelembung (bubble) pesan chat.
// ==========================================
// Widget ini menentukan tampilan pesan berdasarkan apakah pesan tersebut
// milik kita (isMyChat = true) atau milik orang lain (isMyChat = false).
//
// Perbedaan tampilan:
// - Pesan kita    : posisi di kanan, warna biru muda, sudut bawah kanan tanpa radius.
// - Pesan lain    : posisi di kiri, warna putih, sudut bawah kiri tanpa radius.
class MessageBubble extends StatelessWidget {
  // Isi teks pesan yang akan ditampilkan di dalam bubble.
  final String content;

  // Nama/email pengirim pesan, ditampilkan di atas bubble.
  final String sender;

  // Penanda apakah pesan ini milik pengguna yang sedang login atau bukan.
  // true  = pesan dari kita sendiri (ditampilkan di kanan)
  // false = pesan dari orang lain (ditampilkan di kiri)
  final bool isMyChat;

  // Constructor dengan named parameter yang wajib diisi.
  const MessageBubble({
    super.key,
    required this.content,
    required this.sender,
    required this.isMyChat,
  });

  // Style teks default untuk nama pengirim (warna abu-abu, ukuran 12).
  final textStyle = const TextStyle(
    color: Colors.black54,
    fontSize: 12.0,
  );

  // BorderRadius untuk pesan milik sendiri (kanan bawah tidak melengkung).
  // Bentuknya: sudut kiri atas, kiri bawah, dan kanan atas melengkung;
  // sudut kanan bawah lurus (menunjukkan "ekor" bubble arah kanan bawah).
  final senderBorderRadius = const BorderRadius.only(
    topLeft: Radius.circular(20),
    bottomLeft: Radius.circular(20),
    topRight: Radius.circular(20),
  );

  // BorderRadius untuk pesan orang lain (kiri bawah tidak melengkung).
  // Bentuknya: sudut kanan atas, kanan bawah, dan kiri atas melengkung;
  // sudut kiri bawah lurus (menunjukkan "ekor" bubble arah kiri bawah).
  final otherBorderRadius = const BorderRadius.only(
    topRight: Radius.circular(20),
    topLeft: Radius.circular(20),
    bottomRight: Radius.circular(20),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Memberikan jarak antar bubble pesan.
      padding: const EdgeInsets.all(8.0),
      child: Column(
        // Mengatur posisi horizontal:
        // - CrossAxisAlignment.end   = rata kanan (pesan sendiri)
        // - CrossAxisAlignment.start = rata kiri (pesan orang lain)
        crossAxisAlignment: isMyChat ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          // Menampilkan nama/email pengirim di atas bubble pesan.
          Text(
            sender,
            style: textStyle,
          ),
          // Card digunakan sebagai container bubble pesan dengan bayangan (elevation).
          Card(
            // Warna bubble: biru muda jika pesan sendiri, putih jika pesan orang lain.
            color: isMyChat ? Colors.lightBlue : Colors.white,
            // Membentuk rounded rectangle dengan border radius yang berbeda
            // untuk pesan sendiri vs pesan orang lain.
            shape: RoundedRectangleBorder(
              borderRadius: isMyChat ? senderBorderRadius : otherBorderRadius,
            ),
            // Bayangan di bawah card untuk memberikan efek "mengapung".
            elevation: 5.0,
            child: Padding(
              // Padding di dalam bubble agar teks tidak menempel ke tepi.
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 16.0,
              ),
              child: Text(
                // Menampilkan isi teks pesan.
                content,
                // Styling teks isi: 
                // - Putih jika pesan sendiri (agar kontras dengan latar biru).
                // - Abu-abu jika pesan orang lain (agar kontras dengan latar putih).
                // - Ukuran font lebih besar (15) dari nama pengirim (12).
                style: textStyle.copyWith(
                  color: isMyChat ? Colors.white : Colors.black54,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
