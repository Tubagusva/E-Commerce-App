// import library-library yang diperlukan
import 'package:flutter/material.dart'; // library utama/dasar Flutter
import 'package:curved_navigation_bar/curved_navigation_bar.dart'; // untuk membuat bottom navigation bar yang melengkung
import 'package:badges/badges.dart'
    as badges; // untuk menampilkan badge/notifikasi count (dipakai sebagai alias badges)
import 'package:flutter_application_3/chat_detail_page.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart'; // untuk menampilkan rating bar
import 'package:clippy_flutter/clippy_flutter.dart';
import 'login_page.dart'; // Halaman login custom
import 'home_page.dart'; // Halaman beranda
/* // Halaman profil user
import 'chat_list_page.dart'; // Halaman daftar chat
import 'chat_detail_page.dart'; // Halaman detail percakapan
import 'product_detail_page.dart'; // Halaman detail produk
import 'cart_page.dart'; // Halaman keranjang belanja
*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: const LoginPage(),

      routes: {
        '/home': (context) => const HomePage(),
        '/chat-detail': (context) => const ChatDetailPage(),
        /*
        '/profile': (context) => const ProfilePage(),
        '/chat-list': (context) => const ChatListPage(),
        '/product-detail': (context) {
          final args = 
            ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return ProductDetailPage(product: args['product']);
        }
        '/cart': (context) => const CartPage(),
        */
      },
    );
  }
}
