import 'package:flutter/material.dart';

// Fungsi utama yang akan dijalankan pertama kali saat aplikasi dimulai
void main() {
  // runApp adalah fungsi untuk menjalankan aplikasi Flutter
  runApp(const MyApp());
}

// Widget utama aplikasi yang mengatur tema dan halaman awal
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Menghilangkan banner debug di pojok kanan atas
      debugShowCheckedModeBanner: false,
      // Mengatur tema aplikasi
      theme: ThemeData(
        // Mengatur skema warna utama
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // Mengaktifkan Material Design 3
        useMaterial3: true,
      ),
      // Menentukan halaman awal aplikasi
      home: const HomePage(),
    );
  }
}

// Halaman utama yang berisi TabBar untuk navigasi antar contoh
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  // Controller untuk mengatur TabBar
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Inisialisasi TabController dengan 3 tab
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    // Membersihkan TabController saat widget dihapus
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar adalah bar di bagian atas aplikasi
      appBar: AppBar(
        // Judul aplikasi
        title: const Text('Belajar GridView, Card & ListTile'),
        // Menambahkan TabBar di bawah AppBar
        bottom: TabBar(
          controller: _tabController,
          // Daftar tab yang akan ditampilkan
          tabs: const [
            Tab(icon: Icon(Icons.grid_view), text: 'GridView'),
            Tab(icon: Icon(Icons.card_giftcard), text: 'Card'),
            Tab(icon: Icon(Icons.list), text: 'ListTile'),
          ],
        ),
      ),
      // Body menggunakan TabBarView untuk menampilkan konten sesuai tab yang dipilih
      body: TabBarView(
        controller: _tabController,
        children: const [
          // Tab pertama: Contoh GridView
          GridViewExample(),
          // Tab kedua: Contoh Card
          CardExample(),
          // Tab ketiga: Contoh ListTile
          ListTileExample(),
        ],
      ),
    );
  }
}

// ============================================
// CONTOH 1: GRIDVIEW
// ============================================
// GridView digunakan untuk menampilkan data dalam bentuk grid (baris dan kolom)
class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  // Daftar data dummy untuk ditampilkan dalam grid
  final List<String> items = const [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
    'Item 5',
    'Item 6',
    'Item 7',
    'Item 8',
    'Item 9',
    'Item 10',
    'Item 11',
    'Item 12',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Padding memberikan jarak dari tepi layar
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        // Jumlah kolom dalam grid (2 kolom)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Jumlah kolom
          crossAxisSpacing: 10, // Jarak horizontal antar item
          mainAxisSpacing: 10, // Jarak vertikal antar item
          childAspectRatio: 1.0, // Rasio lebar:tinggi (1:1 = persegi)
        ),
        // Jumlah total item yang akan ditampilkan
        itemCount: items.length,
        // Fungsi yang membangun setiap item dalam grid
        itemBuilder: (context, index) {
          return Container(
            // Dekorasi untuk memberikan warna dan bentuk pada container
            decoration: BoxDecoration(
              // Warna background dengan opacity
              color: Colors.blue.withOpacity(0.1),
              // Membuat sudut melengkung (border radius)
              borderRadius: BorderRadius.circular(10),
              // Menambahkan border
              border: Border.all(color: Colors.blue, width: 2),
            ),
            // Center widget untuk menempatkan teks di tengah
            child: Center(
              child: Column(
                // MainAxisAlignment untuk mengatur posisi vertikal
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon untuk setiap item
                  Icon(Icons.star, size: 40, color: Colors.blue[700]),
                  const SizedBox(height: 8), // Jarak antara icon dan teks
                  // Teks yang menampilkan nama item
                  Text(
                    items[index],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ============================================
// CONTOH 2: CARD
// ============================================
// Card adalah widget yang menampilkan konten dalam bentuk kartu dengan shadow
class CardExample extends StatelessWidget {
  const CardExample({super.key});

  // Daftar data produk untuk ditampilkan dalam card
  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Laptop',
      'price': 'Rp 8.000.000',
      'icon': Icons.laptop,
      'color': Colors.blue,
    },
    {
      'name': 'Smartphone',
      'price': 'Rp 5.000.000',
      'icon': Icons.smartphone,
      'color': Colors.green,
    },
    {
      'name': 'Headphone',
      'price': 'Rp 1.500.000',
      'icon': Icons.headphones,
      'color': Colors.orange,
    },
    {
      'name': 'Keyboard',
      'price': 'Rp 800.000',
      'icon': Icons.keyboard,
      'color': Colors.purple,
    },
    {
      'name': 'Mouse',
      'price': 'Rp 300.000',
      'icon': Icons.mouse,
      'color': Colors.red,
    },
    {
      'name': 'Monitor',
      'price': 'Rp 3.500.000',
      'icon': Icons.monitor,
      'color': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // Padding untuk seluruh list
      padding: const EdgeInsets.all(16.0),
      // Jumlah item dalam list
      itemCount: products.length,
      // Fungsi yang membangun setiap card
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          // Elevation menentukan tinggi shadow (semakin besar, semakin tinggi)
          elevation: 4,
          // Margin untuk memberikan jarak antar card
          margin: const EdgeInsets.only(bottom: 16),
          // Shape untuk membuat sudut melengkung
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          // Child adalah konten yang ada di dalam card
          child: InkWell(
            // Memberikan efek ripple saat card diklik
            onTap: () {
              // Menampilkan snackbar saat card diklik
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Anda memilih: ${product['name']}'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            // Border radius untuk efek ripple
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              // Padding di dalam card
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Container untuk icon dengan background berwarna
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: (product['color'] as Color).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      product['icon'] as IconData,
                      size: 30,
                      color: product['color'] as Color,
                    ),
                  ),
                  const SizedBox(width: 16), // Jarak antara icon dan teks
                  // Column untuk menampilkan nama dan harga
                  Expanded(
                    child: Column(
                      // Align untuk mengatur posisi teks ke kiri
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nama produk
                        Text(
                          product['name'] as String,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4), // Jarak kecil
                        // Harga produk
                        Text(
                          product['price'] as String,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Icon panah di sebelah kanan
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey[400],
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ============================================
// CONTOH 3: LISTTILE
// ============================================
// ListTile adalah widget khusus untuk menampilkan item dalam list dengan struktur yang rapi
class ListTileExample extends StatelessWidget {
  const ListTileExample({super.key});

  // Daftar data kontak untuk ditampilkan dalam ListTile
  final List<Map<String, dynamic>> contacts = const [
    {
      'name': 'Ahmad Rizki',
      'phone': '081234567890',
      'avatar': Icons.person,
      'status': 'Online',
    },
    {
      'name': 'Siti Nurhaliza',
      'phone': '081234567891',
      'avatar': Icons.person,
      'status': 'Offline',
    },
    {
      'name': 'Budi Santoso',
      'phone': '081234567892',
      'avatar': Icons.person,
      'status': 'Online',
    },
    {
      'name': 'Dewi Lestari',
      'phone': '081234567893',
      'avatar': Icons.person,
      'status': 'Away',
    },
    {
      'name': 'Eko Prasetyo',
      'phone': '081234567894',
      'avatar': Icons.person,
      'status': 'Online',
    },
    {
      'name': 'Fitri Handayani',
      'phone': '081234567895',
      'avatar': Icons.person,
      'status': 'Offline',
    },
  ];

  // Fungsi untuk mendapatkan warna berdasarkan status
  Color getStatusColor(String status) {
    switch (status) {
      case 'Online':
        return Colors.green;
      case 'Offline':
        return Colors.grey;
      case 'Away':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // Padding untuk seluruh list
      padding: const EdgeInsets.all(8.0),
      // Jumlah item dalam list
      itemCount: contacts.length,
      // Fungsi yang membangun setiap ListTile
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return Card(
          // Margin untuk memberikan jarak antar card
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          // ListTile adalah widget khusus untuk item list
          child: ListTile(
            // Leading adalah widget di sebelah kiri (biasanya icon atau avatar)
            leading: CircleAvatar(
              // Background color untuk avatar
              backgroundColor: Colors.blue[100],
              // Icon di dalam avatar
              child: Icon(
                contact['avatar'] as IconData,
                color: Colors.blue[700],
              ),
            ),
            // Title adalah teks utama di ListTile
            title: Text(
              contact['name'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            // Subtitle adalah teks kedua di bawah title
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                // Menampilkan nomor telepon
                Text(contact['phone'] as String),
                const SizedBox(height: 4),
                // Menampilkan status dengan indikator warna
                Row(
                  children: [
                    // Indikator bulat untuk status
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: getStatusColor(contact['status'] as String),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    // Teks status
                    Text(
                      contact['status'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: getStatusColor(contact['status'] as String),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // Trailing adalah widget di sebelah kanan (biasanya icon atau action)
            trailing: IconButton(
              icon: const Icon(Icons.phone),
              color: Colors.blue,
              // Aksi saat icon diklik
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Memanggil ${contact['name']}...'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
            // Aksi saat ListTile diklik
            onTap: () {
              // Menampilkan dialog dengan informasi kontak
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(contact['name'] as String),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nomor: ${contact['phone']}'),
                      const SizedBox(height: 8),
                      Text('Status: ${contact['status']}'),
                    ],
                  ),
                  actions: [
                    // Tombol untuk menutup dialog
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
