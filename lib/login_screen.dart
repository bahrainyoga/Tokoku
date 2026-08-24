import 'package:flutter/material.dart';
// Mengimpor package Material dari Flutter.
// Package ini menyediakan widget dan fitur yang digunakan untuk membuat
// tampilan aplikasi seperti Scaffold, TextField, ElevatedButton,
// SnackBar, Icon, Container, dan berbagai widget Material lainnya.

import 'home_screen.dart';
// Mengimpor file home_screen.dart.
// File ini diperlukan karena setelah login berhasil, aplikasi akan
// melakukan navigasi menuju HomeScreen.

// ==========================================================
// HALAMAN LOGIN
// ==========================================================

class LoginScreen extends StatefulWidget {
  // LoginScreen menggunakan StatefulWidget karena halaman Login
  // memiliki beberapa data yang dapat berubah selama aplikasi berjalan.
  //
  // Contohnya:
  // 1. Status loading ketika tombol Login ditekan.
  // 2. Status password apakah sedang ditampilkan atau disembunyikan.
  //
  // Karena nilai tersebut dapat berubah, kita membutuhkan StatefulWidget.

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
  // createState() digunakan untuk membuat State yang mengatur
  // logic dan tampilan dari LoginScreen.
  //
  // Logic yang berhubungan dengan LoginScreen kemudian ditulis
  // di dalam class _LoginScreenState.
}


// ==========================================================
// STATE / LOGIC HALAMAN LOGIN
// ==========================================================

class _LoginScreenState extends State<LoginScreen> {

  // ========================================================
  // CONTROLLER INPUT
  // ========================================================

  // Controller digunakan untuk mengambil isi dari TextField.
  //
  // usernameController digunakan untuk mengambil username yang
  // diketik oleh pengguna.
  //
  // passwordController digunakan untuk mengambil password yang
  // diketik oleh pengguna.
  //
  // Dengan TextEditingController, kita tidak hanya menampilkan
  // TextField, tetapi juga bisa mengambil data input tersebut
  // ketika proses Login dijalankan.

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();


  // ========================================================
  // STATE PASSWORD
  // ========================================================

  // Variabel ini digunakan untuk menentukan apakah password
  // sedang ditampilkan atau disembunyikan.
  //
  // Nilai false berarti password disembunyikan.
  // Nilai true berarti password ditampilkan.
  //
  // Nilai ini dapat berubah ketika pengguna menekan tombol
  // icon mata pada input password.

  bool isPasswordVisible = false;


  // ========================================================
  // STATE LOADING
  // ========================================================

  // Variabel ini digunakan untuk mengetahui apakah proses Login
  // sedang berlangsung.
  //
  // false berarti proses Login belum berjalan.
  // true berarti aplikasi sedang memproses Login.
  //
  // Variabel ini juga digunakan untuk mengubah tampilan tombol
  // Login menjadi CircularProgressIndicator ketika proses berlangsung.

  bool isLoading = false;


  // ========================================================
  // WARNA UTAMA APLIKASI
  // ========================================================

  // Konstanta warna digunakan supaya warna yang sama tidak perlu
  // ditulis berulang-ulang di banyak bagian kode.
  //
  // blue digunakan sebagai warna utama aplikasi.
  // cyan digunakan sebagai warna pendukung, terutama pada gradient logo.

  static const blue = Color(0xFF2563EB);
  static const cyan = Color(0xFF06B6D4);


  // ========================================================
  // FUNGSI PROSES LOGIN
  // ========================================================

  void login() async {

    // Mengambil isi username dari TextField.
    //
    // .text digunakan untuk mengambil teks yang sedang berada
    // di dalam usernameController.
    //
    // .trim() digunakan untuk menghilangkan spasi yang tidak
    // diperlukan pada awal dan akhir input.

    final username = usernameController.text.trim();


    // Mengambil isi password dengan cara yang sama.
    //
    // Data password diambil dari passwordController kemudian
    // dibersihkan dari spasi yang tidak diperlukan.

    final password = passwordController.text.trim();


    // ========================================================
    // MENENTUKAN ROLE
    // ========================================================

    // Variabel role digunakan untuk menyimpan role pengguna
    // setelah username dan password berhasil diverifikasi.
    //
    // Tipe String? berarti role bisa berisi String seperti
    // 'Admin' atau 'User', tetapi juga bisa bernilai null.
    //
    // Nilai null nantinya digunakan untuk menunjukkan bahwa
    // login tidak berhasil.

    String? role;


    // ========================================================
    // VALIDASI AKUN ADMIN
    // ========================================================

    // Program mengecek apakah username dan password yang dimasukkan
    // sesuai dengan akun Admin yang sudah ditentukan.
    //
    // Operator && berarti kedua kondisi harus benar.
    //
    // Jika username adalah 'admin' DAN password adalah '12345',
    // maka login dianggap valid dan role diisi dengan 'Admin'.

    if (username == 'admin' && password == '12345') {
      role = 'Admin';


    // ========================================================
    // VALIDASI AKUN USER
    // ========================================================

    // Jika kondisi Admin sebelumnya tidak terpenuhi, program
    // mengecek kondisi kedua menggunakan else if.
    //
    // Jika username adalah 'user' dan password adalah '12345',
    // maka role akan diisi dengan 'User'.

    } else if (username == 'user' && password == '12345') {
      role = 'User';
    }


    // ========================================================
    // CEK HASIL LOGIN
    // ========================================================

    // Setelah username dan password diperiksa, program mengecek
    // apakah variabel role memiliki nilai atau masih null.
    //
    // Jika role != null, berarti username dan password cocok
    // dengan salah satu akun yang tersedia.
    //
    // Dengan kata lain, kondisi ini menandakan LOGIN BERHASIL.

    if (role != null) {

      // Mengubah status loading menjadi true.
      //
      // setState() digunakan untuk memberitahu Flutter bahwa ada
      // perubahan data pada tampilan.
      //
      // Setelah isLoading menjadi true, widget akan dibangun ulang
      // dan tombol Login akan berubah menjadi indikator loading.

      setState(() => isLoading = true);


      // Memberikan jeda selama 700 milidetik.
      //
      // Pada project ini delay digunakan untuk memberikan efek
      // loading sebelum pengguna diarahkan ke halaman Home.
      //
      // Karena menggunakan await, program menunggu proses delay
      // selesai sebelum menjalankan kode berikutnya.

      await Future.delayed(
        const Duration(milliseconds: 700),
      );


      // ========================================================
      // CEK MOUNTED
      // ========================================================

      // mounted digunakan untuk mengecek apakah State dari halaman
      // Login masih terhubung dengan widget yang ada di widget tree.
      //
      // Karena sebelumnya kita menggunakan await, selama proses
      // menunggu bisa saja halaman Login sudah ditutup atau tidak
      // lagi aktif.
      //
      // Jika halaman sudah tidak aktif, fungsi dihentikan dengan
      // return agar kode berikutnya tidak mencoba menggunakan
      // context dari halaman yang sudah tidak tersedia.

      if (!mounted) return;


      // ========================================================
      // NAVIGASI LOGIN -> HOME
      // ========================================================

      // Navigator.pushReplacement digunakan untuk berpindah
      // dari halaman Login ke halaman Home.
      //
      // pushReplacement berbeda dengan push biasa karena halaman
      // Login digantikan oleh halaman Home.
      //
      // Jadi setelah pengguna berhasil Login, halaman Login tidak
      // tetap berada sebagai halaman sebelumnya dalam navigation stack.

      Navigator.pushReplacement(
        context,

        // MaterialPageRoute digunakan untuk menentukan halaman
        // tujuan yang akan dibuka oleh Navigator.

        MaterialPageRoute(
          builder: (_) => HomeScreen(

            // Username yang sudah diambil dari input Login
            // dikirim ke HomeScreen.

            username: username,

            // Role yang sudah berhasil ditentukan juga dikirim
            // ke HomeScreen.
            //
            // Tanda ! digunakan karena pada kondisi ini kita sudah
            // memastikan role tidak null melalui if (role != null).

            role: role!,
          ),
        ),
      );


    // ========================================================
    // LOGIN GAGAL
    // ========================================================

    } else {

      // Jika role masih null, berarti username atau password
      // yang dimasukkan tidak sesuai dengan akun yang tersedia.
      //
      // Karena login gagal, aplikasi tidak berpindah ke Home.
      // Sebagai gantinya, aplikasi menampilkan pesan error kepada user.

      ScaffoldMessenger.of(context).showSnackBar(

        // SnackBar digunakan untuk menampilkan pesan singkat
        // di bagian bawah layar.

        SnackBar(

          // Membuat posisi SnackBar menjadi floating sehingga
          // terlihat seperti card yang mengambang.

          behavior: SnackBarBehavior.floating,

          // Memberikan jarak antara SnackBar dengan tepi layar.

          margin: const EdgeInsets.all(16),

          // Menggunakan warna merah untuk menandakan adanya error.

          backgroundColor: Colors.red,

          // Membuat sudut SnackBar menjadi lebih membulat.

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),

          // Pesan yang ditampilkan ketika login gagal.

          content: const Text(
            'Username atau password salah!',
          ),
        ),
      );
    }
  }


  // ==========================================================
  // DISPOSE CONTROLLER
  // ==========================================================

  @override
  void dispose() {

    // Ketika halaman Login sudah tidak digunakan,
    // usernameController harus dihentikan atau dibersihkan.
    //
    // Ini dilakukan supaya resource yang digunakan oleh controller
    // tidak terus tersimpan ketika halaman sudah ditutup.

    usernameController.dispose();


    // Membersihkan passwordController dengan alasan yang sama.

    passwordController.dispose();


    // Memanggil dispose() milik parent class State.
    //
    // Ini penting supaya proses pembersihan lifecycle dari State
    // Flutter tetap berjalan dengan benar.

    super.dispose();
  }


  // ==========================================================
  // MEMBANGUN TAMPILAN LOGIN
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    // Scaffold digunakan sebagai struktur dasar halaman Login.
    // Di dalam Scaffold terdapat body yang berisi seluruh tampilan
    // halaman Login.

    return Scaffold(

      // ========================================================
      // BACKGROUND LOGIN
      // ========================================================

      // Container digunakan sebagai pembungkus utama background.
      // Pada bagian decoration, kita membuat gradient agar tampilan
      // halaman Login tidak hanya menggunakan satu warna.

      body: Container(
        decoration: const BoxDecoration(

          // LinearGradient menghasilkan perpindahan warna
          // secara bertahap dari satu titik ke titik lainnya.

          gradient: LinearGradient(
            colors: [
              Color(0xFFEFF6FF),
              Colors.white,
              Color(0xFFECFEFF),
            ],

            // Gradient dimulai dari kiri atas.

            begin: Alignment.topLeft,

            // Gradient berakhir di kanan bawah.

            end: Alignment.bottomRight,
          ),
        ),


        // SafeArea digunakan agar isi halaman tidak tertutup
        // oleh bagian sistem seperti status bar atau notch.

        child: SafeArea(
          child: Center(

            // Center digunakan agar isi utama ditempatkan
            // di tengah area yang tersedia.

            child: SingleChildScrollView(

              // Memberikan jarak 24 pixel di sekitar isi halaman.

              padding: const EdgeInsets.all(24),

              // Column digunakan untuk menyusun komponen Login
              // secara vertikal dari atas ke bawah.

              child: Column(
                children: [

                  // Menampilkan logo aplikasi.

                  _logo(),

                  const SizedBox(height: 18),

                  // Menampilkan nama aplikasi.

                  const Text(
                    'Tokoku',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Menampilkan teks sambutan kepada pengguna.

                  const Text(
                    'Selamat datang kembali 👋',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Menampilkan card yang berisi form Login.
                  //
                  // Form Login dipisahkan ke dalam function tersendiri
                  // agar kode build() lebih rapi dan mudah dibaca.

                  _loginCard(),

                  const SizedBox(height: 18),

                  // Menampilkan informasi akun demo yang bisa digunakan
                  // untuk melakukan testing Login.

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


  // ==========================================================
  // WIDGET LOGO
  // ==========================================================

  // Function ini digunakan untuk membuat logo aplikasi.
  // Dipisahkan menjadi function sendiri supaya kode utama build()
  // tidak terlalu panjang.

  Widget _logo() {

    return Container(

      // Menentukan ukuran logo.

      width: 85,
      height: 85,

      decoration: BoxDecoration(

        // Menggunakan gradient biru dan cyan pada background logo.

        gradient: const LinearGradient(
          colors: [blue, cyan],
        ),

        // Membuat sudut logo menjadi membulat.

        borderRadius: BorderRadius.circular(26),

        // Memberikan efek bayangan pada logo.

        boxShadow: [
          BoxShadow(
            color: blue.withOpacity(.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      // Icon tas belanja digunakan sebagai simbol aplikasi Tokoku.

      child: const Icon(
        Icons.shopping_bag_rounded,
        color: Colors.white,
        size: 45,
      ),
    );
  }


  // ==========================================================
  // CARD FORM LOGIN
  // ==========================================================

  // Function ini digunakan untuk membuat card yang berisi
  // seluruh form Login, mulai dari judul, username, password,
  // sampai tombol Login.

  Widget _loginCard() {

    return Container(

      // Memberikan jarak antara isi card dengan batas card.

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(

        // Warna background card dibuat putih.

        color: Colors.white,

        // Membuat sudut card menjadi membulat.

        borderRadius: BorderRadius.circular(24),

        // Memberikan bayangan agar card terlihat terpisah
        // dari background halaman.

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      // Column digunakan untuk menyusun semua komponen
      // form Login secara vertikal.

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Judul form Login.

          const Text(
            'Login',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          // Deskripsi singkat form.

          const Text(
            'Masukkan akun untuk melanjutkan',
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 22),

          // Input username.
          //
          // usernameController diberikan ke function _input
          // supaya TextField dapat menyimpan input username.

          _input(
            controller: usernameController,
            label: 'Username',
            hint: 'Masukkan username',
            icon: Icons.person_outline_rounded,
          ),

          const SizedBox(height: 16),

          // Input password.
          //
          // passwordController digunakan untuk mengambil input password.
          //
          // password: true memberitahu function _input bahwa field
          // ini merupakan field password.

          _input(
            controller: passwordController,
            label: 'Password',
            hint: 'Masukkan password',
            icon: Icons.lock_outline_rounded,
            password: true,
          ),

          const SizedBox(height: 22),

          // ======================================================
          // TOMBOL LOGIN
          // ======================================================

          SizedBox(
            width: double.infinity,
            height: 52,

            child: ElevatedButton(

              // Jika isLoading bernilai true, onPressed menjadi null
              // sehingga tombol tidak bisa ditekan.
              //
              // Jika isLoading false, tombol dapat ditekan dan
              // akan menjalankan function login.

              onPressed: isLoading ? null : login,

              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                elevation: 3,
              ),

              // Tampilan isi tombol berubah berdasarkan isLoading.
              //
              // Jika true, tampil CircularProgressIndicator.
              // Jika false, tampil teks Login dan icon panah.

              child: isLoading

                  // ==================================================
                  // KONDISI LOADING
                  // ==================================================

                  ? const SizedBox(
                      width: 22,
                      height: 22,

                      // Indicator berputar yang menunjukkan
                      // proses Login sedang berjalan.

                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )

                  // ==================================================
                  // KONDISI NORMAL
                  // ==================================================

                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        // Teks tombol.

                        Text(
                          'Login',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        SizedBox(width: 8),

                        // Icon panah sebagai indikator bahwa tombol
                        // digunakan untuk melanjutkan proses.

                        Icon(Icons.arrow_forward_rounded),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // FUNCTION INPUT USERNAME / PASSWORD
  // ==========================================================

  // Function _input() digunakan untuk membuat TextField.
  //
  // Function ini dibuat agar username dan password tidak perlu
  // dibuat dengan kode TextField yang berbeda-beda.
  //
  // Kita cukup memanggil _input() lalu mengirim controller,
  // label, hint, icon, dan status password.

  Widget _input({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,

    // Parameter password menentukan apakah field ini merupakan
    // input password atau bukan.
    //
    // Default-nya false, sehingga jika tidak diberikan nilai,
    // field dianggap sebagai input biasa.

    bool password = false,
  }) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Menampilkan label seperti Username atau Password.

        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF334155),
          ),
        ),

        const SizedBox(height: 7),

        // ======================================================
        // TEXT FIELD
        // ======================================================

        TextField(

          // Controller digunakan untuk mengambil dan mengontrol
          // isi input yang dimasukkan pengguna.

          controller: controller,

          // Jika password bernilai true dan password belum
          // ditampilkan, maka input akan disembunyikan.
          //
          // Contohnya:
          // password = true
          // isPasswordVisible = false
          // maka obscureText = true.
          //
          // Jika tombol mata ditekan dan isPasswordVisible menjadi true,
          // maka password akan ditampilkan.

          obscureText: password && !isPasswordVisible,

          // Jika pengguna menekan tombol Enter/Done pada keyboard
          // ketika sedang berada di input password, function login()
          // akan langsung dijalankan.
          //
          // Untuk field username, onSubmitted tidak melakukan apa-apa
          // karena kondisi password bernilai false.

          onSubmitted: password ? (_) => login() : null,

          decoration: InputDecoration(
            hintText: hint,

            // prefixIcon menampilkan icon di sebelah kiri TextField.

            prefixIcon: Icon(
              icon,
              color: blue,
            ),


            // ==================================================
            // SHOW / HIDE PASSWORD
            // ==================================================

            // suffixIcon hanya ditampilkan jika field merupakan
            // field password.
            //
            // Untuk username, nilainya null sehingga tombol mata
            // tidak muncul.

            suffixIcon: password
                ? IconButton(

                    // Ketika tombol mata ditekan, nilai
                    // isPasswordVisible dibalik.
                    //
                    // false menjadi true.
                    // true menjadi false.

                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },

                    // Icon juga berubah sesuai kondisi password.
                    //
                    // Jika password sedang terlihat,
                    // gunakan icon visibility.
                    //
                    // Jika password sedang disembunyikan,
                    // gunakan icon visibility_off.

                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_rounded,
                    ),
                  )
                : null,

            // Mengaktifkan background pada TextField.

            filled: true,

            fillColor: const Color(0xFFF8FAFC),

            // Border ketika TextField belum dipilih.

            enabledBorder: _border(),

            // Border ketika TextField sedang aktif/dipilih.
            // Di sini warna border berubah menjadi biru dan
            // ketebalannya menjadi 2 pixel.

            focusedBorder: _border(blue, 2),

            // Border default TextField.

            border: _border(),
          ),
        ),
      ],
    );
  }


  // ==========================================================
  // FUNCTION MEMBUAT BORDER
  // ==========================================================

  // Function _border() dibuat supaya kode pembuatan border
  // tidak perlu ditulis berulang kali.
  //
  // Function ini menerima dua parameter:
  // color = warna border
  // width = ketebalan border
  //
  // Keduanya memiliki nilai default sehingga function tetap
  // bisa dipanggil tanpa memberikan parameter.

  OutlineInputBorder _border([
    Color color = const Color(0xFFE2E8F0),
    double width = 1,
  ]) {

    return OutlineInputBorder(

      // Membuat sudut border menjadi membulat.

      borderRadius: BorderRadius.circular(14),

      borderSide: BorderSide(

        // Mengatur warna border.

        color: color,

        // Mengatur ketebalan border.

        width: width,
      ),
    );
  }


  // ==========================================================
  // CARD AKUN DEMO
  // ==========================================================

  // Function ini membuat bagian "Akun Demo".
  //
  // Tujuannya untuk memberikan informasi akun yang bisa digunakan
  // saat melakukan testing aplikasi tanpa harus mencari-cari
  // username dan password secara manual.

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

          // ====================================================
          // JUDUL AKUN DEMO
          // ====================================================

          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Icon informasi.

              Icon(
                Icons.info_outline_rounded,
                color: blue,
                size: 18,
              ),

              SizedBox(width: 6),

              // Judul bagian akun demo.

              Text(
                'Akun Demo',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ====================================================
          // AKUN ADMIN DAN USER
          // ====================================================

          Row(
            children: [

              // Menampilkan card akun Admin.

              _account('Admin', 'admin'),

              const SizedBox(width: 10),

              // Menampilkan card akun User.

              _account('User', 'user'),
            ],
          ),

          const SizedBox(height: 10),

          // Password yang digunakan oleh kedua akun demo.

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


  // ==========================================================
  // CARD KECIL AKUN ADMIN / USER
  // ==========================================================

  // Function _account() digunakan untuk membuat tampilan card
  // akun Admin dan User.
  //
  // Daripada menulis kode UI dua kali, kita membuat satu function
  // yang bisa menerima role dan username sebagai parameter.

  Widget _account(
    String role,
    String username,
  ) {

    // Expanded digunakan supaya dua card akun dapat membagi
    // ruang yang tersedia secara proporsional di dalam Row.

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(13),
        ),

        child: Column(
          children: [

            // ==================================================
            // ICON BERDASARKAN ROLE
            // ==================================================

            // Program menggunakan kondisi ternary untuk menentukan icon.
            //
            // Jika role adalah Admin, tampil icon admin.
            // Jika bukan Admin, tampil icon user.

            Icon(
              role == 'Admin'
                  ? Icons.admin_panel_settings_rounded
                  : Icons.person_rounded,
              color: blue,
              size: 22,
            ),

            const SizedBox(height: 4),

            // Menampilkan role akun.

            Text(
              role,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),

            // Menampilkan username akun.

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