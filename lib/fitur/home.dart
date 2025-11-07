import 'package:flutter/material.dart';
import 'package:skillpas_mel/auth/login.dart';
import 'package:skillpas_mel/auth/registrasi.dart';
import 'package:skillpas_mel/fitur/detail.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeMarketplace extends StatelessWidget {
  const HomeMarketplace({super.key});

  // Fungsi Beli via WhatsApp
  void _beliViaWhatsApp(String produk) async {
    final Uri url = Uri.parse(
      'https://wa.me/6281234567890?text=Halo,%20saya%20ingin%20beli%20$produk',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: const Color(0xFF102863),
        elevation: 3,
        title: Row(
          children: [
            Image.asset('assets/image/lgmarket.png', width: 35, height: 35),
            const SizedBox(width: 8),
            const Text(
              'Marketplace Sekolah',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          Builder(
            builder: (context) {
              double screenWidth = MediaQuery.of(context).size.width;

              // Jika layar kecil (HP)
              if (screenWidth < 750) {
                return PopupMenuButton<String>(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  color: Colors.white,
                  onSelected: (value) {
                    switch (value) {
                      case 'Login':
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                        break;
                      case 'Register':
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterPage(),
                          ),
                        );
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'Beranda',
                      child: Text('Beranda'),
                    ),
                    const PopupMenuItem(value: 'Toko', child: Text('Toko')),
                    const PopupMenuItem(value: 'Produk', child: Text('Produk')),
                    const PopupMenuItem(value: 'Kontak', child: Text('Kontak')),
                    const PopupMenuDivider(),
                    const PopupMenuItem(
                      value: 'Login',
                      child: Row(
                        children: [
                          Icon(Icons.login, size: 18, color: Colors.black54),
                          SizedBox(width: 8),
                          Text('Login'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'Register',
                      child: Row(
                        children: [
                          Icon(
                            Icons.person_add,
                            size: 18,
                            color: Colors.black54,
                          ),
                          SizedBox(width: 8),
                          Text('Register'),
                        ],
                      ),
                    ),
                  ],
                );
              }

              // Jika layar besar (laptop/web)
              return Row(
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Beranda',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Toko',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Produk',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Kontak',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.login,
                      size: 18,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Login',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                      shape: const StadiumBorder(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.person_add,
                      size: 18,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Register',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2CCE75),
                      shape: const StadiumBorder(),
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Stack(
              children: [
                Container(
                  height: 280,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/image/lgmarket.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(height: 280, color: Colors.black.withOpacity(0.5)),
                Positioned.fill(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Selamat Datang di Marketplace Sekolah',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Temukan berbagai toko dan produk menarik — dari makanan, minuman, hingga fashion dan aksesoris!',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Pilihan Toko
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
              child: Column(
                children: [
                  const Text(
                    '🛍️ Pilihan Toko',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF102863),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _TokoCard(
                        icon: Icons.restaurant_menu,
                        color: Color(0xFF2CCE75),
                        title: 'Toko Makanan Lezat',
                        desc: 'Aneka makanan rumahan dan snack kekinian.',
                      ),
                      _TokoCard(
                        icon: Icons.local_drink,
                        color: Color(0xFF0F2F63),
                        title: 'Toko Minuman Segar',
                        desc: 'Minuman dingin, kopi, dan jus buah segar.',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Produk
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '🍽️ Produk Unggulan Sekolah',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2CCE75),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    alignment: WrapAlignment.start,
                    children: [
                      _ProdukCard(
                        image: 'assets/image/nasgor.jpg',
                        title: 'Nasi Goreng Spesial',
                        price: 'Rp 20.000',
                        onDetailPressed: (context) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DetailProdukPage(
                                namaProduk: 'Nasi Goreng Spesial',
                                harga: 'Rp 20.000',
                                deskripsi:
                                    'Nasi goreng spesial dengan ayam suwir, telur, dan bumbu rempah khas rumahan.',
                                gambar: 'assets/image/nasgor.jpg',
                              ),
                            ),
                          );
                        },
                        onBeliPressed: () =>
                            _beliViaWhatsApp('Nasi Goreng Spesial'),
                      ),
                      _ProdukCard(
                        image: 'assets/image/snack.jpg',
                        title: 'Snack Kering',
                        price: 'Rp 10.000',
                        onDetailPressed: (context) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DetailProdukPage(
                                namaProduk: 'Snack Kering',
                                harga: 'Rp 10.000',
                                deskripsi:
                                    'Cemilan kering gurih dan renyah, cocok untuk menemani waktu istirahatmu.',
                                gambar: 'assets/image/snack.jpg',
                              ),
                            ),
                          );
                        },
                        onBeliPressed: () => _beliViaWhatsApp('Snack Kering'),
                      ),
                      _ProdukCard(
                        image: 'assets/image/jus.jpg',
                        title: 'Jus Mangga',
                        price: 'Rp 10.000',
                        onDetailPressed: (context) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DetailProdukPage(
                                namaProduk: 'Jus Mangga',
                                harga: 'Rp 10.000',
                                deskripsi:
                                    'Jus mangga asli segar tanpa pemanis buatan, cocok dinikmati saat cuaca panas.',
                                gambar: 'assets/image/jus.jpg',
                              ),
                            ),
                          );
                        },
                        onBeliPressed: () => _beliViaWhatsApp('Jus Mangga'),
                      ),
                      _ProdukCard(
                        image: 'assets/image/kopi.jpg',
                        title: 'Kopi Susu',
                        price: 'Rp 15.000',
                        onDetailPressed: (context) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DetailProdukPage(
                                namaProduk: 'Kopi Susu',
                                harga: 'Rp 15.000',
                                deskripsi:
                                    'Kopi susu kekinian dengan campuran susu creamy dan aroma kopi yang kuat.',
                                gambar: 'assets/image/kopi.jpg',
                              ),
                            ),
                          );
                        },
                        onBeliPressed: () => _beliViaWhatsApp('Kopi Susu'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              color: const Color(0xFF102863),
              padding: const EdgeInsets.all(16),
              child: const Center(
                child: Text(
                  '© 2025 Marketplace Sekolah | Dibuat dengan ❤️',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CARD TOKO
class _TokoCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String desc;

  const _TokoCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.grey[300],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 40),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 6),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// CARD PRODUK
class _ProdukCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final Function(BuildContext) onDetailPressed;
  final VoidCallback onBeliPressed;

  const _ProdukCard({
    required this.image,
    required this.title,
    required this.price,
    required this.onDetailPressed,
    required this.onBeliPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.grey[300],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 160,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.asset(image, height: 100, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    price,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: onBeliPressed,
                    icon: const Icon(Icons.chat, color: Colors.white, size: 16),
                    label: const Text(
                      'Beli via WhatsApp',
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2CCE75),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => onDetailPressed(context),
                    child: const Text(
                      'Lihat Detail',
                      style: TextStyle(color: Color(0xFF102863), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
