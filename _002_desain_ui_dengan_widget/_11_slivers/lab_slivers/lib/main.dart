import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab Slivers',
      theme: ThemeData(useMaterial3: true),
      home: const SliverLabPage(),
    );
  }
}

class SliverLabPage extends StatelessWidget {
  const SliverLabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Slivers harus berada di dalam CustomScrollView
      body: CustomScrollView(
        slivers: [
          // 1) SliverAppBar: appbar yang bisa expand/collapse saat scroll
          SliverAppBar(
            expandedHeight: 200,
            pinned: true, // tetap terlihat di atas saat sudah mengecil
            floating: false,
            snap: false,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Slivers Lab"),
              background: Image.network(
                "https://images.unsplash.com/photo-1770567351994-dd4a743ab1e6?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2) SliverToBoxAdapter: untuk menyisipkan widget NON-sliver (misal Text, Container, dsb)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Ini adalah widget biasa (bukan sliver). "
                "Kita sisipkan ke dalam CustomScrollView menggunakan SliverToBoxAdapter.",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),

          // 3) SliverGrid: grid dalam satu scroll yang sama
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid.builder(
              itemCount: 8,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 kolom
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.6, // lebar:tinggi
              ),
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Text(
                    "Grid $index",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ),

          // Spacer kecil di bawah grid (masih widget biasa, jadi pakai SliverToBoxAdapter)
          const SliverToBoxAdapter(
            child: SizedBox(height: 16),
          ),

          // 4) Header list (widget biasa)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Daftar Item (SliverList - lazy loading)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // 5) SliverList.builder: list panjang, item dibuat saat diperlukan (lebih hemat memori)
          SliverList.builder(
            itemCount: 30,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(child: Text("${index + 1}")),
                title: Text("Item ke-${index + 1}"),
                subtitle: const Text("Ini dibuat pakai SliverList.builder"),
              );
            },
          ),

          // 6) BONUS: SliverFixedExtentList
          // Cocok kalau semua item list tingginya sama -> performa bisa lebih optimal
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Bonus: SliverFixedExtentList (tinggi item sama)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          SliverFixedExtentList.builder(
            itemExtent: 70, // semua item tinggi 70
            itemCount: 10,
            itemBuilder: (context, index) {
              return Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text("Fixed item ${index + 1} (height: 70)"),
              );
            },
          ),

          // Biar ada jarak bawah
          const SliverToBoxAdapter(
            child: SizedBox(height: 24),
          ),
        ],
      ),
    );
  }
}
