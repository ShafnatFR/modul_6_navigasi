import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

// Konfigurasi GoRouter (Latihan #4)
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HalamanBeranda();
      },
    ),
    GoRoute(
      path: '/jelajah',
      builder: (BuildContext context, GoRouterState state) {
        return const HalamanJelajah();
      },
    ),
    GoRoute(
      path: '/akun',
      builder: (BuildContext context, GoRouterState state) {
        return const HalamanAkun();
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Latihan #4: Menggunakan MaterialApp.router dengan GoRouter
    return MaterialApp.router(
      title: 'Praktikum Navigasi',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}

class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum Navigasi'),
        // Latihan #3: Tombol untuk membuka endDrawer dari sisi kanan
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ),
        ],
      ),
      // Latihan #3: Drawer tampil dari sisi kanan menggunakan endDrawer
      endDrawer: Drawer(
        child: ListView(
          // Penting: Hilangkan semua padding dari ListView
          padding: EdgeInsets.zero,
          children: <Widget>[
            // Latihan #2: DrawerHeader menampilkan logo Telkom University
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.red.shade700,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.asset(
                      'assets/image.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Telkom University',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.library_books),
              title: const Text('Lihat Koleksi'),
              onTap: () {
                Navigator.pop(context); // Tutup drawer dulu
                // Latihan #4: Navigasi menggunakan go_router
                context.go('/jelajah');
              },
            ),
            ListTile(
              leading: const Icon(Icons.man_3),
              title: const Text('Akun'),
              onTap: () {
                Navigator.pop(context); // Tutup drawer dulu
                // Latihan #4: Navigasi menggunakan go_router
                context.go('/akun');
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text('Ini adalah tampilan Halaman Beranda'),
      ),
    );
  }
}

// Latihan #5 & #6: HalamanJelajah dengan BottomNavigationBar dan GridView
class HalamanJelajah extends StatefulWidget {
  const HalamanJelajah({super.key});

  @override
  State<HalamanJelajah> createState() => _HalamanJelajahState();
}

class _HalamanJelajahState extends State<HalamanJelajah> {
  int _selectedIndex = 0;

  // Label untuk setiap tab
  final List<String> _tabLabels = ['Formal', 'Kasual', 'Vintage'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Koleksi'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: _buildGridView(_tabLabels[_selectedIndex]),
      // Latihan #5: BottomNavigationBar dengan 3 tujuan
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.red.shade700,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.business_center),
            label: 'Formal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.weekend),
            label: 'Kasual',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Vintage',
          ),
        ],
      ),
    );
  }

  // Latihan #6: GridView menampilkan gambar-gambar pakaian
  Widget _buildGridView(String category) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Card(
          clipBehavior: Clip.antiAlias,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Gambar pakaian (menggunakan 1 file yang sama - Latihan #6)
              Expanded(
                child: Image.asset(
                  'assets/clothing.png',
                  fit: BoxFit.cover,
                ),
              ),
              // Label kategori dan nomor item
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  '$category ${index + 1}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class HalamanAkun extends StatelessWidget {
  const HalamanAkun({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Akun'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: const Center(
        child: Text('Ini adalah tampilan Halaman Akun'),
      ),
    );
  }
}
