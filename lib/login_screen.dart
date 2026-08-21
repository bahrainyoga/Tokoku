import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil isi username dan password.
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  // Menentukan apakah password sedang ditampilkan.
  bool isPasswordVisible = false;

  // Menentukan apakah proses login sedang berjalan.
  bool isLoading = false;

  // Warna utama aplikasi.
  static const blue = Color(0xFF2563EB);
  static const cyan = Color(0xFF06B6D4);

  // Fungsi untuk memproses login.
  void login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    // Menentukan role berdasarkan akun yang digunakan.
    String? role;

    if (username == 'admin' && password == '12345') {
      role = 'Admin';
    } else if (username == 'user' && password == '12345') {
      role = 'User';
    }

    // Jika login berhasil, tampilkan loading lalu masuk Home.
    if (role != null) {
      setState(() => isLoading = true);

      await Future.delayed(const Duration(milliseconds: 700));

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            username: username,
            role: role!,
          ),
        ),
      );
    } else {
      // Jika login gagal, tampilkan pesan error.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          content: const Text('Username atau password salah!'),
        ),
      );
    }
  }

  // Membersihkan controller ketika halaman ditutup.
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background gradient halaman login.
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFEFF6FF),
              Colors.white,
              Color(0xFFECFEFF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Logo aplikasi.
                  _logo(),

                  const SizedBox(height: 18),

                  // Nama aplikasi.
                  const Text(
                    'Tokoku',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Subtitle halaman login.
                  const Text(
                    'Selamat datang kembali 👋',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Card utama login.
                  _loginCard(),

                  const SizedBox(height: 18),

                  // Informasi akun demo.
                  _demoAccount(),

                  const SizedBox(height: 20),

                  // Footer aplikasi.
                  const Text(
                    '© 2026 Tokoku',
                    style: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget logo Tokoku.
  Widget _logo() {
    return Container(
      width: 85,
      height: 85,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [blue, cyan],
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: blue.withOpacity(.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Icon(
        Icons.shopping_bag_rounded,
        color: Colors.white,
        size: 45,
      ),
    );
  }

  // Card yang berisi form login.
  Widget _loginCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul form.
          const Text(
            'Login',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'Masukkan akun untuk melanjutkan',
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 22),

          // Input username.
          _input(
            controller: usernameController,
            label: 'Username',
            hint: 'Masukkan username',
            icon: Icons.person_outline_rounded,
          ),

          const SizedBox(height: 16),

          // Input password.
          _input(
            controller: passwordController,
            label: 'Password',
            hint: 'Masukkan password',
            icon: Icons.lock_outline_rounded,
            password: true,
          ),

          const SizedBox(height: 22),

          // Tombol login.
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: isLoading ? null : login,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
              ),
              child: isLoading
                  // Loading ketika login sedang diproses.
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  // Tampilan tombol normal.
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Login',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget input username/password.
  Widget _input({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool password = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label input.
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF334155),
          ),
        ),

        const SizedBox(height: 7),

        // Field input.
        TextField(
          controller: controller,
          obscureText: password && !isPasswordVisible,
          onSubmitted: password ? (_) => login() : null,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: blue),

            // Tombol show/hide password.
            suffixIcon: password
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_rounded,
                    ),
                  )
                : null,

            filled: true,
            fillColor: const Color(0xFFF8FAFC),

            // Border default.
            enabledBorder: _border(),

            // Border ketika input dipilih.
            focusedBorder: _border(blue, 2),

            border: _border(),
          ),
        ),
      ],
    );
  }

  // Membuat border input agar tidak ditulis berulang.
  OutlineInputBorder _border([
    Color color = const Color(0xFFE2E8F0),
    double width = 1,
  ]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }

  // Card akun demo untuk memudahkan testing.
  Widget _demoAccount() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        children: [
          // Judul akun demo.
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: blue,
                size: 18,
              ),
              SizedBox(width: 6),
              Text(
                'Akun Demo',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Dua akun demo.
          Row(
            children: [
              _account('Admin', 'admin'),
              const SizedBox(width: 10),
              _account('User', 'user'),
            ],
          ),

          const SizedBox(height: 10),

          // Password demo.
          const Text(
            'Password: 12345',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  // Card kecil untuk akun Admin/User.
  Widget _account(String role, String username) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          children: [
            Icon(
              role == 'Admin'
                  ? Icons.admin_panel_settings_rounded
                  : Icons.person_rounded,
              color: blue,
              size: 22,
            ),
            const SizedBox(height: 4),
            Text(
              role,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            Text(
              username,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}