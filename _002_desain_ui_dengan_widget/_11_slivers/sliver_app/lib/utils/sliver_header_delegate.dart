import 'package:flutter/material.dart';
import 'dart:math';

// Membuat class "MySliverHeaderDelegate" yang mewarisi SliverPersistentHeaderDelegate.
// Delegate ini dipakai untuk mengatur perilaku/ukuran SliverPersistentHeader (header yang bisa “nempel” dan berubah tinggi saat scroll).
class MySliverHeaderDelegate extends SliverPersistentHeaderDelegate {
  // Tinggi minimum header (saat sudah “menciut”/collapse).
  final double minHeight;

  // Tinggi maksimum header (saat masih “mengembang”/expanded).
  final double maxHeight;

  // Isi widget yang akan ditampilkan sebagai header.
  final Widget child;

  // Constructor untuk mengisi nilai minHeight, maxHeight, dan child.
  // "required" artinya wajib diisi saat membuat objek ini.
  MySliverHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  // Method build dipanggil Flutter saat header perlu digambar ulang.
  // - context: info lokasi widget di tree
  // - shrinkOffset: seberapa banyak header sudah mengecil karena scroll (0 berarti belum mengecil)
  // - overlapsContent: true jika header menumpuk konten di bawahnya
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    // Di contoh ini, kita tidak memanfaatkan shrinkOffset / overlapsContent.
    // Kita langsung mengembalikan child apa adanya.
    return child;
  }

  // maxExtent adalah tinggi maksimum yang boleh dimiliki header.
  // Flutter akan memakai nilai ini sebagai ukuran paling tinggi saat expanded.
  @override
  double get maxExtent => max(maxHeight, minHeight);

  // minExtent adalah tinggi minimum yang boleh dimiliki header.
  // Flutter akan memakai nilai ini sebagai ukuran paling kecil saat collapsed.
  @override
  double get minExtent => minHeight;

  // shouldRebuild menentukan apakah header perlu dibuat ulang saat delegate berubah.
  // oldDelegate adalah delegate versi sebelumnya untuk dibandingkan.
  @override
  bool shouldRebuild(covariant MySliverHeaderDelegate oldDelegate) {
    // Kalau salah satu nilai berbeda, maka return true (perlu rebuild).
    // - maxHeight berubah
    // - minHeight berubah
    // - child berubah
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
