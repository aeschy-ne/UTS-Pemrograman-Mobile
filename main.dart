import 'package:flutter/material.dart';

// ============================================
// MAIN FUNCTION - Titik Awal Aplikasi
// ============================================
// Fungsi main() adalah entry point aplikasi Flutter
// runApp() akan menjalankan widget MyApp sebagai root aplikasi
void main() {
  runApp(const MyApp());
}

// ============================================
// ROOT WIDGET - MyApp
// ============================================
// StatelessWidget: Widget yang tidak berubah setelah dibuat
// Digunakan untuk konfigurasi aplikasi secara keseluruhan
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // title: Judul aplikasi yang muncul di task switcher
      title: 'MyShop Mini',

      // debugShowCheckedModeBanner: false = menghilangkan banner "DEBUG" di pojok kanan atas
      debugShowCheckedModeBanner: false,

      // theme: Konfigurasi tema warna aplikasi
      theme: ThemeData(
        // primarySwatch: Warna utama aplikasi (AppBar, Button, dll)
        // Cara mengubah: Ganti Colors.deepPurple dengan Colors.red, Colors.green, dll
        primarySwatch: Colors.deepPurple,

        // useMaterial3: Menggunakan desain Material Design 3 (lebih modern)
        useMaterial3: true,

        // colorScheme: Skema warna aplikasi
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),

      // home: Halaman pertama yang ditampilkan saat aplikasi dibuka
      home: const HomeScreen(),
    );
  }
}

// ============================================
// MODEL DATA - Category
// ============================================
// Class untuk menyimpan data kategori
// Cara mengubah: Tambahkan property baru seperti 'String description'
class Category {
  final String name; // Nama kategori
  final IconData icon; // Icon kategori
  final String label; // Label untuk ditampilkan

  Category({required this.name, required this.icon, required this.label});
}

// ============================================
// MODEL DATA - Product
// ============================================
// Class untuk menyimpan data produk
// Cara mengubah: Tambahkan property seperti 'String description', 'int stock'
class Product {
  final String name; // Nama produk
  final double price; // Harga produk
  final IconData icon; // Icon produk
  final String category; // Kategori produk

  Product({
    required this.name,
    required this.price,
    required this.icon,
    required this.category,
  });
}

// ============================================
// HOME SCREEN - Halaman Utama
// ============================================
// Menampilkan TITLE "MyShop Mini" dan daftar kategori
// UI: Column dengan Text(title), Row dengan 3 Card (Kategori)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Method untuk mendapatkan daftar kategori
  // Cara mengubah: Edit/tambah kategori di list ini
  // PENTING: Sesuai spesifikasi, ada 4 kategori: Makanan, Minuman, Baju, Celana
  // Namun di soal disebutkan Elektronik juga, jadi saya tambahkan 4 kategori
  List<Category> getCategories() {
    return [
      Category(name: 'Makanan', icon: Icons.restaurant_menu, label: 'Makanan'),
      Category(name: 'Minuman', icon: Icons.local_drink, label: 'Minuman'),
      Category(name: 'Elektronik', icon: Icons.devices, label: 'Elektronik'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final categories = getCategories();

    return Scaffold(
      // backgroundColor: Warna latar belakang halaman
      // Cara mengubah: Ganti dengan Colors.grey[100], Colors.white, dll
      backgroundColor: Colors.grey[50],

      // body: Konten utama halaman
      // SafeArea: Memastikan konten tidak tertutup notch/status bar
      body: SafeArea(
        child: Padding(
          // padding: Jarak dari tepi layar
          // Cara mengubah: Ubah nilai 20.0 menjadi 16.0, 24.0, dll
          padding: const EdgeInsets.all(20.0),

          // Column: Menyusun widget secara vertikal
          child: Column(
            // crossAxisAlignment: Alignment horizontal dari children
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ============================================
              // TITLE SECTION
              // ============================================
              // Text untuk menampilkan judul "MyShop Mini"
              const Text(
                'MyShop Mini',
                style: TextStyle(
                  fontSize: 32, // Ukuran font (ubah sesuai kebutuhan)
                  fontWeight: FontWeight.bold, // Ketebalan font
                  color: Colors.deepPurple, // Warna teks
                  letterSpacing: 1.2, // Jarak antar huruf
                ),
              ),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                'Pilih kategori yang Anda inginkan',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),

              // SizedBox: Memberikan jarak vertikal
              // Cara mengubah: Ubah nilai height (20, 30, 40, dll)
              const SizedBox(height: 30),

              // ============================================
              // CATEGORY SECTION
              // ============================================
              // Text label untuk section kategori
              const Text(
                'Kategori',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 16),

              // Row: Menyusun widget secara horizontal
              // Menampilkan 3 Card dalam 1 baris
              Row(
                // mainAxisAlignment: Alignment horizontal dari children
                // spaceEvenly: Membagi ruang sama rata antar children
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Loop untuk membuat card kategori
                  // Cara menambah kategori: Tambahkan data di getCategories()
                  for (var category in categories)
                    // Expanded: Membuat widget mengisi ruang yang tersedia
                    Expanded(
                      child: Padding(
                        // Memberikan jarak antar card
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),

                        // GestureDetector/InkWell: Membuat widget bisa diklik
                        child: InkWell(
                          // onTap: Fungsi yang dijalankan saat card diklik
                          // Navigator.push: Berpindah ke halaman ProductListScreen
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductListScreen(
                                  categoryName: category.name,
                                ),
                              ),
                            );
                          },

                          // Card: Container dengan elevasi (bayangan)
                          child: Card(
                            // elevation: Tinggi bayangan card (0-24)
                            // Cara mengubah: Ubah nilai (2, 4, 8, dll)
                            elevation: 3,

                            // shape: Bentuk card
                            shape: RoundedRectangleBorder(
                              // borderRadius: Membuat sudut rounded
                              // Cara mengubah: Ubah nilai circular (8, 12, 20, dll)
                              borderRadius: BorderRadius.circular(16),
                            ),

                            // color: Warna background card
                            // Cara mengubah: Ganti dengan Colors.blue, Colors.red, dll
                            color: Colors.white,

                            child: Container(
                              // padding: Jarak dari tepi card ke konten
                              padding: const EdgeInsets.symmetric(
                                vertical: 24.0,
                                horizontal: 8.0,
                              ),

                              // Column: Menyusun icon dan label vertikal
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // ============================================
                                  // ICON KATEGORI
                                  // ============================================
                                  // Container dengan background lingkaran untuk icon
                                  Container(
                                    // padding: Jarak di dalam container
                                    padding: const EdgeInsets.all(16.0),

                                    // decoration: Dekorasi container
                                    decoration: BoxDecoration(
                                      // shape: Bentuk container (circle = lingkaran)
                                      shape: BoxShape.circle,

                                      // gradient: Warna gradient untuk background
                                      // Cara mengubah: Ganti warna gradient
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Colors.deepPurple.shade300,
                                          Colors.deepPurple.shade600,
                                        ],
                                      ),

                                      // boxShadow: Bayangan container
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.deepPurple.withOpacity(
                                            0.3,
                                          ),
                                          blurRadius: 8,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),

                                    // Icon: Menampilkan icon
                                    child: Icon(
                                      category.icon,
                                      // size: Ukuran icon
                                      // Cara mengubah: Ubah nilai (24, 32, 40, dll)
                                      size: 36,
                                      color: Colors.white,
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  // ============================================
                                  // LABEL KATEGORI
                                  // ============================================
                                  // Text: Menampilkan nama kategori
                                  Text(
                                    category.label,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                    // textAlign: Alignment teks
                                    textAlign: TextAlign.center,
                                    // maxLines: Maksimal baris teks
                                    maxLines: 2,
                                    // overflow: Handling jika teks terlalu panjang
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// PRODUCT LIST SCREEN - Halaman Daftar Produk
// ============================================
// Menampilkan TITLE "[Nama Kategori]" dan Grid 2 kolom berisi produk
// UI: Column dengan Text(title), Grid (2 kolom) berisi Card produk
class ProductListScreen extends StatelessWidget {
  final String categoryName;

  const ProductListScreen({super.key, required this.categoryName});

  // Method untuk mendapatkan daftar produk berdasarkan kategori
  // Cara mengubah: Tambah/edit produk di list masing-masing kategori
  List<Product> getProducts() {
    // Map untuk menyimpan produk per kategori
    // Cara menambah kategori: Tambahkan key baru dengan list produknya
    Map<String, List<Product>> productsByCategory = {
      'Makanan': [
        Product(
          name: 'Nasi Goreng',
          price: 15000,
          icon: Icons.rice_bowl,
          category: 'Makanan',
        ),
        Product(
          name: 'Mie Ayam',
          price: 12000,
          icon: Icons.ramen_dining,
          category: 'Makanan',
        ),
        Product(
          name: 'Sate Ayam',
          price: 20000,
          icon: Icons.restaurant,
          category: 'Makanan',
        ),
        Product(
          name: 'Bakso',
          price: 13000,
          icon: Icons.soup_kitchen,
          category: 'Makanan',
        ),
        Product(
          name: 'Gado-Gado',
          price: 10000,
          icon: Icons.set_meal,
          category: 'Makanan',
        ),
        Product(
          name: 'Rendang',
          price: 25000,
          icon: Icons.dinner_dining,
          category: 'Makanan',
        ),
      ],
      'Minuman': [
        Product(
          name: 'Es Teh',
          price: 5000,
          icon: Icons.local_cafe,
          category: 'Minuman',
        ),
        Product(
          name: 'Jus Jeruk',
          price: 8000,
          icon: Icons.emoji_food_beverage,
          category: 'Minuman',
        ),
        Product(
          name: 'Kopi',
          price: 10000,
          icon: Icons.coffee,
          category: 'Minuman',
        ),
        Product(
          name: 'Susu',
          price: 7000,
          icon: Icons.local_drink,
          category: 'Minuman',
        ),
        Product(
          name: 'Smoothie',
          price: 15000,
          icon: Icons.blender,
          category: 'Minuman',
        ),
        Product(
          name: 'Air Mineral',
          price: 3000,
          icon: Icons.water_drop,
          category: 'Minuman',
        ),
      ],
      'Elektronik': [
        Product(
          name: 'Smartphone',
          price: 3000000,
          icon: Icons.phone_android,
          category: 'Elektronik',
        ),
        Product(
          name: 'Laptop',
          price: 8000000,
          icon: Icons.laptop,
          category: 'Elektronik',
        ),
        Product(
          name: 'Headphone',
          price: 500000,
          icon: Icons.headphones,
          category: 'Elektronik',
        ),
        Product(
          name: 'Smart Watch',
          price: 1500000,
          icon: Icons.watch,
          category: 'Elektronik',
        ),
        Product(
          name: 'Tablet',
          price: 4000000,
          icon: Icons.tablet,
          category: 'Elektronik',
        ),
        Product(
          name: 'Speaker',
          price: 750000,
          icon: Icons.speaker,
          category: 'Elektronik',
        ),
      ],
    };

    // Mengembalikan list produk sesuai kategori
    // ?? [] artinya jika null, return list kosong
    return productsByCategory[categoryName] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final products = getProducts();

    return Scaffold(
      backgroundColor: Colors.grey[50],

      // AppBar: Bar di bagian atas halaman
      appBar: AppBar(
        // title: Judul di AppBar (nama kategori)
        title: Text(
          categoryName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        // backgroundColor: Warna background AppBar
        // Cara mengubah: Ganti dengan Colors.blue, Colors.red, dll
        backgroundColor: Colors.deepPurple,

        // foregroundColor: Warna teks dan icon di AppBar
        foregroundColor: Colors.white,

        // elevation: Tinggi bayangan AppBar
        elevation: 0,

        // centerTitle: Menempatkan title di tengah
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Header dengan gradient
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.deepPurple, Colors.deepPurple.shade300],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Menampilkan jumlah produk tersedia
                Text(
                  '${products.length} Produk Tersedia',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pilih produk yang Anda inginkan',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),

          // ============================================
          // GRID SECTION - 2 KOLOM
          // ============================================
          // Expanded: Membuat GridView mengisi ruang tersisa
          Expanded(
            child: GridView.builder(
              // padding: Jarak dari tepi GridView
              // Cara mengubah: Ubah nilai 16.0
              padding: const EdgeInsets.all(16.0),

              // gridDelegate: Mengatur tata letak grid
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                // crossAxisCount: Jumlah kolom
                // Cara mengubah: Ubah jadi 3 untuk 3 kolom, 1 untuk 1 kolom
                crossAxisCount: 2,

                // crossAxisSpacing: Jarak horizontal antar card
                // Cara mengubah: Ubah nilai (12, 16, 20, dll)
                crossAxisSpacing: 16,

                // mainAxisSpacing: Jarak vertikal antar card
                // Cara mengubah: Ubah nilai (12, 16, 20, dll)
                mainAxisSpacing: 16,

                // childAspectRatio: Rasio lebar:tinggi card
                // Cara mengubah: Ubah nilai (0.7 = lebih tinggi, 1.2 = lebih lebar)
                childAspectRatio: 0.75,
              ),

              // itemCount: Jumlah item yang ditampilkan
              itemCount: products.length,

              // itemBuilder: Builder untuk setiap item
              itemBuilder: (context, index) {
                final product = products[index];

                // InkWell: Membuat card bisa diklik dengan efek ripple
                return InkWell(
                  // onTap: Aksi saat card diklik
                  // Navigasi ke halaman ProductDetailScreen
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailScreen(product: product),
                      ),
                    );
                  },

                  // Card: Container dengan elevasi
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: Colors.white,

                    // Column: Menyusun konten card secara vertikal
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ============================================
                        // ICON SECTION
                        // ============================================
                        // Expanded: Mengisi ruang untuk icon
                        Expanded(
                          flex: 3,
                          child: Container(
                            decoration: BoxDecoration(
                              // Gradient background untuk icon
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.deepPurple.shade100,
                                  Colors.deepPurple.shade200,
                                ],
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),

                            // Center: Menempatkan icon di tengah
                            child: Center(
                              child: Icon(
                                product.icon,
                                size: 64,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                        ),

                        // ============================================
                        // INFO SECTION (Label + Price)
                        // ============================================
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Label produk (nama)
                                Text(
                                  product.name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                // Price (harga)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.deepPurple.shade50,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Rp ${_formatPrice(product.price)}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.deepPurple.shade700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Helper method untuk format harga
  // Mengubah 15000 menjadi "15.000"
  String _formatPrice(double price) {
    return price
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }
}

// ============================================
// PRODUCT DETAIL SCREEN - Halaman Detail Produk
// ============================================
// Menampilkan detail produk: Icon, Nama, dan Harga
// UI: Column(centered) dengan Icon, Text(nama), Text(harga)
// + Tombol BACK untuk kembali ke ProductListScreen
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],

      // AppBar dengan tombol back otomatis
      appBar: AppBar(
        title: const Text(
          'Detail Produk',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),

      // body: Konten utama halaman
      body: Column(
        children: [
          // Header gradient
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.deepPurple, Colors.deepPurple.shade300],
              ),
            ),
            child: Column(
              children: [
                // ============================================
                // ICON SECTION (CENTERED)
                // ============================================
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(product.icon, size: 80, color: Colors.deepPurple),
                ),
              ],
            ),
          ),

          // Content section
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // ============================================
                          // NAMA PRODUK (product.name)
                          // ============================================
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 12),

                          // Badge kategori
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.deepPurple.shade200,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              product.category,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.deepPurple.shade700,
                              ),
                            ),
                          ),

                          const SizedBox(height: 32),

                          // Divider
                          Divider(thickness: 1, color: Colors.grey.shade300),

                          const SizedBox(height: 24),

                          // Label "Harga"
                          Text(
                            'Harga',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ============================================
                          // HARGA PRODUK (product.price)
                          // ============================================
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.deepPurple,
                                  Colors.deepPurple.shade700,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.deepPurple.withOpacity(0.4),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Text(
                              'Rp ${_formatPrice(product.price)}',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                          const SizedBox(height: 32),

                          // ============================================
                          // TOMBOL BACK
                          // ============================================
                          // Tombol untuk kembali ke ProductListScreen
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              // onTap back: Kembali ke halaman sebelumnya
                              // Navigator.pop: Menghapus halaman saat ini dari stack
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.arrow_back),
                              label: const Text(
                                'Kembali ke Daftar Produk',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple.shade100,
                                foregroundColor: Colors.deepPurple,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 2,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Tombol tambahan (contoh)
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // Aksi saat tombol diklik
                                // ScaffoldMessenger: Menampilkan notifikasi SnackBar
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${product.name} ditambahkan ke favorit!',
                                    ),
                                    backgroundColor: Colors.green,
                                    duration: const Duration(seconds: 2),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.favorite_border),
                              label: const Text(
                                'Tambah ke Favorit',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.deepPurple,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                side: BorderSide(
                                  color: Colors.deepPurple.shade300,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method untuk format harga
  // Mengubah 15000 menjadi "15.000"
  String _formatPrice(double price) {
    return price
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }
}
