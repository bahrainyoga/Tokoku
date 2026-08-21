import 'package:flutter/material.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  // Data user yang dikirim dari halaman Login.
  final String username;
  final String role;

  const HomeScreen({
    super.key,
    required this.username,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    // Menentukan tampilan berdasarkan role user.
    final isAdmin = role == 'Admin';
    final primary = isAdmin ? const Color(0xFF7C3AED) : const Color(0xFF2563EB);
    final secondary = isAdmin ? const Color(0xFF9333EA) : const Color(0xFF06B6D4);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      // AppBar berisi logo Tokoku dan tombol profile.
      appBar: AppBar(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.shopping_bag_rounded),
            SizedBox(width: 10),
            Text(
              'Tokoku',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            // Membuka halaman profile.
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  username: username,
                  role: role,
                ),
              ),
            ),
            icon: Icon(
              isAdmin
                  ? Icons.admin_panel_settings_rounded
                  : Icons.person_rounded,
            ),
          ),
        ],
      ),

      // Isi utama halaman Home.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kartu sambutan user.
            _welcome(primary, secondary, isAdmin),

            const SizedBox(height: 25),

            // Judul bagian statistik.
            _title('Ringkasan'),

            const SizedBox(height: 12),

            // Statistik produk dan user/pesanan.
            Row(
              children: [
                Expanded(
                  child: _stat(
                    Icons.shopping_bag_rounded,
                    'Produk',
                    isAdmin ? '24' : '120+',
                    primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _stat(
                    isAdmin
                        ? Icons.people_rounded
                        : Icons.receipt_long_rounded,
                    isAdmin ? 'Users' : 'Pesanan',
                    isAdmin ? '48' : '8',
                    secondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Judul menu berdasarkan role.
            _title(isAdmin ? 'Menu Admin' : 'Menu Utama'),

            const SizedBox(height: 12),

            // Menu berbeda untuk Admin dan User.
            Row(
              children: [
                Expanded(
                  child: _menu(
                    isAdmin
                        ? Icons.inventory_2_rounded
                        : Icons.shopping_bag_rounded,
                    isAdmin ? 'Produk' : 'Produk',
                    isAdmin ? 'Kelola produk' : 'Cari produk',
                    primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _menu(
                    isAdmin
                        ? Icons.people_alt_rounded
                        : Icons.shopping_cart_rounded,
                    isAdmin ? 'Users' : 'Keranjang',
                    isAdmin ? 'Data pengguna' : 'Lihat keranjang',
                    isAdmin ? secondary : Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Menu pesanan Admin/User.
            _wideMenu(
              Icons.receipt_long_rounded,
              isAdmin ? 'Semua Pesanan' : 'Pesanan Saya',
              isAdmin
                  ? 'Kelola seluruh pesanan'
                  : 'Lihat riwayat pesanan',
              Colors.green,
            ),

            const SizedBox(height: 30),

            // Footer aplikasi.
            Center(
              child: Text(
                '🛍 Tokoku • Belanja mudah & nyaman',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Membuat judul section agar tidak berulang.
  Widget _title(String text) => Text(
        text,
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E293B),
        ),
      );

  // Membuat kartu sambutan dengan gradient.
  Widget _welcome(Color primary, Color secondary, bool isAdmin) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primary, secondary],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Badge role user.
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.18),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              isAdmin ? '✓ ADMIN' : '👤 USER',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Sapaan username.
          Text(
            'Halo, $username! 👋',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          // Deskripsi berdasarkan role.
          Text(
            isAdmin
                ? 'Kelola toko kamu dengan mudah.'
                : 'Temukan produk favoritmu hari ini.',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // Membuat kartu statistik.
  Widget _stat(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    return _card(
      child: Row(
        children: [
          _iconBox(icon, color),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Membuat kartu menu berbentuk kotak.
  Widget _menu(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return _card(
      height: 145,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconBox(icon, color),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // Membuat menu pesanan berbentuk horizontal.
  Widget _wideMenu(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return _card(
      child: Row(
        children: [
          _iconBox(icon, color),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  // Membuat background icon agar UI lebih modern.
  Widget _iconBox(IconData icon, Color color) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withOpacity(.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: color,
        size: 25,
      ),
    );
  }

  // Card umum yang digunakan oleh statistik dan menu.
  Widget _card({
    required Widget child,
    double? height,
  }) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}