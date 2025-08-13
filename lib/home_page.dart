import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'chat_detail_page.dart'; // Halaman detail percakapan
import 'profile_page.dart'; // Halaman profil user
import 'package:flutter_application_3/models/product.dart'; 
import 'package:flutter_application_3/widgets/category_card.dart';
import 'package:flutter_application_3/widgets/category_card.dart';
import 'package:flutter_application_3/widgets/product_card.dart';
import 'package:flutter_application_3/product_detail_page.dart';

// Model produk
// Model produk

// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

// Halaman Utama Aplikasi Toko Online
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Nomor halaman yang sedang aktif (0 = Home, 1 = Favorit, 2 = Profil)
  int halamanAktif = 0;

  // Daftar produk (data contoh)
   final List<Product> bestSellingProducts = [
    
    Product(
      id: '1',
      name: 'Nike gato',
      price: 29.99,
      image: 'assets/images/nike-gato.jpg',
      rating: 4.5,
      description: 'Comfortable cotton t-shirt for summer',
    ),
    
    Product(
      id: '2',
      name: 'Nike Field General',
      price: 29.99,
      image: 'assets/images/nike-field-general.jpg',
      rating: 4.4,
      description: 'Comfortable cotton t-shirt for summer',
    ),

    Product(
      id: '3',
      name: 'Nike Cortez',
      price: 29.99,
      image: 'assets/images/nike-cortez.jpg',
      rating: 4.5,
      description: 'Comfortable cotton t-shirt for summer',
    ),

    Product(
      id: '4',
      name: 'Nike Air Force',
      price: 29.99,
      image: 'assets/images/air-force.jpg',
      rating: 4.5,
      description: 'Comfortable cotton t-shirt for summer',
    ),
    // Produk lainnya...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Bagian atas aplikasi
      appBar: AppBar(
        title: Text('Just Do It!', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        actions: [
          // Tombol keranjang belanja
          /*
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              // Tampilkan pesan ketika tombol keranjang diklik
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Keranjang belanja dibuka!')),
              );
            },
          ),
          */
        ],
      ),

      // Isi utama halaman
      body: SingleChildScrollView(
        // SingleChildScrollView memungkinkan scrolling ketika konten melebihi layar
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Padding di sekitar konten
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Penataan anak ke kiri
            children: [
              // Bagian Kategori
              const Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16), // Spacer
              // ListView horizontal untuk kategori
              SizedBox(
                height: 120, // Tinggi tetap untuk list kategori
                child: ListView(
                  scrollDirection: Axis.horizontal, // Scroll horizontal
                  children: const [
                    // Widget CategoryCard untuk setiap kategori
                    CategoryCard(
                      title: 'Outfit',
                      icon: Icons.people,
                      color: Colors.black,
                    ),
                    // Kategori lainnya...
                  ],
                ),
              ),

              const SizedBox(height: 24), // Spacer
              // Bagian Best Selling
              const Text(
                'Best Selling',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16), // Spacer
              // GridView untuk menampilkan produk best selling
              GridView.builder(
                shrinkWrap: true, // Menyesuaikan tinggi dengan konten
                physics:
                    const NeverScrollableScrollPhysics(), // Non-aktifkan scroll di dalam grid
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 kolom
                  crossAxisSpacing: 16, // Spasi antar kolom
                  mainAxisSpacing: 16, // Spasi antar baris
                  childAspectRatio: 0.7, // Rasio tinggi terhadap lebar item
                ),
                itemCount: bestSellingProducts.length, // Jumlah produk
                itemBuilder: (context, index) {
                  // Widget ProductCard untuk setiap produk
                  return ProductCard(
                    product: bestSellingProducts[index],

                    onTap: () {
                      // Navigasi ke halaman detail produk ketika diklik
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            product: bestSellingProducts[index],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: CurvedNavigationBar(
        index: halamanAktif, // Halaman yang sedang aktif
        height: 60,
        color: Colors.black,
        backgroundColor: Colors.transparent,
        items: const <Widget>[
          Icon(Icons.home, size: 30, color: Colors.white), // Home
          Icon(Icons.favorite, size: 30, color: Colors.white), // Favorit
          Icon(Icons.person, size: 30, color: Colors.white), // Profil
          Icon(Icons.chat, size: 30, color: Colors.white), // Keranjang
        ],
        onTap: (index) {
          setState(() {
            halamanAktif = index; // Ubah halaman aktif
          });

          // Tampilkan pesan sesuai menu yang diklik

          String pesan = '';
          if (index == 0) {
            pesan = 'Halaman Beranda';
          } else if (index == 1) {
            pesan = 'Halaman Favorit';
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfilePage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ChatDetailPage()),
            );
          }

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(pesan)));
        },
      ),
      /*
      // Menu navigasi bawah
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: halamanAktif, // Halaman yang sedang aktif
        onTap: (index) {
          // Ubah halaman aktif ketika menu diklik
          setState(() {
            halamanAktif = index;
          });

          // Tampilkan pesan sesuai menu yang diklik
          String pesan = '';
          if (index == 0) {
            pesan = 'Halaman Beranda';
          } else if (index == 1) {
            pesan = 'Halaman Favorit';
          } else if (index == 2) {
            pesan = 'Halaman Profil';
          }

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(pesan)));
        },
        items: [
          // Menu Beranda
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          // Menu Favorit
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorit'),
          // Menu Profil
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
      */
    );
  }
}
