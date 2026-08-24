import 'package:flutter/material.dart';
// Mengimpor package Material dari Flutter.
// Package ini menyediakan berbagai widget UI dan fitur yang digunakan
// pada halaman Profile, seperti Scaffold, AppBar, Text, Container,
// AlertDialog, Button, Icon, dan Navigator.

import 'login_screen.dart';
// Mengimpor LoginScreen karena setelah pengguna melakukan Logout,
// aplikasi akan mengarahkan pengguna kembali ke halaman Login.


// ==========================================================
// HALAMAN PROFILE
// ==========================================================

class ProfileScreen extends StatelessWidget {
  // ProfileScreen menggunakan StatelessWidget karena data utama
  // pada halaman ini diterima dari halaman sebelumnya dan tidak
  // diubah secara langsung oleh halaman Profile.
  //
  // Data yang diterima adalah username dan role.


  // ==========================================================
  // DATA USER DARI HALAMAN SEBELUMNYA
  // ==========================================================

  // Menyimpan username pengguna yang sedang login.

  final String username;

  // Menyimpan role pengguna, misalnya Admin atau User.

  final String role;


  // Constructor digunakan untuk menerima data username dan role
  // ketika ProfileScreen dibuat.
  //
  // required berarti kedua data tersebut wajib diberikan
  // ketika halaman Profile dipanggil.

  const ProfileScreen({
    super.key,
    required this.username,
    required this.role,
  });


  // ==========================================================
  // FUNGSI LOGOUT
  // ==========================================================

  // Function logout digunakan untuk menangani proses keluar
  // dari akun.
  //
  // Sebelum benar-benar logout, aplikasi menampilkan dialog
  // konfirmasi supaya pengguna tidak secara tidak sengaja
  // keluar dari akun.

  void logout(BuildContext context) {

    // showDialog digunakan untuk menampilkan dialog di atas
    // halaman Profile.
    //
    // context digunakan untuk menentukan posisi dialog
    // di dalam widget tree aplikasi.

    showDialog(
      context: context,

      // builder digunakan untuk membangun tampilan dialog.

      builder: (_) => AlertDialog(

        // Membuat sudut dialog menjadi lebih membulat.

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        // Judul dialog konfirmasi.

        title: const Text(
          'Logout?',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        // Pesan yang menjelaskan kepada pengguna
        // bahwa aplikasi meminta konfirmasi logout.

        content: const Text(
          'Apakah kamu yakin ingin keluar dari akun ini?',
        ),

        // actions berisi tombol-tombol yang tersedia
        // di dalam dialog.

        actions: [

          // ==================================================
          // TOMBOL BATAL
          // ==================================================

          // Tombol Batal digunakan jika pengguna tidak jadi logout.

          TextButton(
            onPressed: () => Navigator.pop(context),

            // Navigator.pop digunakan untuk menutup dialog.
            // Jadi pengguna kembali ke halaman Profile
            // tanpa melakukan logout.

            child: const Text('Batal'),
          ),


          // ==================================================
          // TOMBOL LOGOUT
          // ==================================================

          ElevatedButton(
            onPressed: () {

              // Pertama, dialog ditutup terlebih dahulu.
              //
              // Navigator.pop() di sini hanya menutup AlertDialog,
              // bukan melakukan logout.

              Navigator.pop(context);


              // =================================================
              // KEMBALI KE LOGIN DAN HAPUS HALAMAN SEBELUMNYA
              // =================================================

              // Navigator.pushAndRemoveUntil digunakan untuk
              // membuka halaman Login sekaligus menghapus halaman
              // sebelumnya dari navigation stack.
              //
              // Dengan cara ini, setelah logout pengguna tidak bisa
              // menekan tombol Back untuk kembali ke Profile atau Home.

              Navigator.pushAndRemoveUntil(

                // context digunakan untuk mengakses Navigator.

                context,

                // Menentukan halaman tujuan setelah Logout,
                // yaitu LoginScreen.

                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),

                // Predicate (_) => false berarti semua route
                // sebelumnya akan dihapus dari navigation stack.
                //
                // Jadi navigation stack akan dibersihkan dan
                // LoginScreen menjadi halaman yang tersisa.

                (_) => false,
              );
            },

            // Tombol Logout menggunakan warna merah karena
            // logout merupakan aksi penting/destruktif.

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),

            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // MEMBANGUN TAMPILAN PROFILE
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    // ========================================================
    // MENENTUKAN ROLE
    // ========================================================

    // role.toLowerCase() digunakan untuk mengubah role menjadi
    // huruf kecil terlebih dahulu.
    //
    // Tujuannya supaya pengecekan tidak bergantung pada
    // penggunaan huruf besar atau kecil.
    //
    // Contohnya:
    // 'Admin' -> 'admin'
    // 'ADMIN' -> 'admin'
    //
    // Jika hasilnya adalah 'admin', maka isAdmin bernilai true.

    final isAdmin = role.toLowerCase() == 'admin';


    // ========================================================
    // MENENTUKAN WARNA UTAMA
    // ========================================================

    // Warna tampilan Profile dibuat berbeda berdasarkan role.
    //
    // Jika user adalah Admin:
    // primary = ungu
    //
    // Jika user adalah User:
    // primary = biru
    //
    // Operator ternary digunakan untuk memilih salah satu
    // dari dua nilai berdasarkan kondisi isAdmin.

    final primary = isAdmin
        ? const Color(0xFF7C3AED)
        : const Color(0xFF2563EB);


    // Warna secondary juga dibuat berbeda berdasarkan role.
    //
    // Admin menggunakan warna ungu tambahan.
    // User menggunakan warna cyan.

    final secondary = isAdmin
        ? const Color(0xFF9333EA)
        : const Color(0xFF06B6D4);


    // ========================================================
    // MENENTUKAN EMAIL
    // ========================================================

    // Email dibuat berdasarkan role.
    //
    // Jika Admin, email yang ditampilkan adalah admin@tokoku.com.
    // Jika User, email yang ditampilkan adalah user@tokoku.com.
    //
    // Ini merupakan data dummy untuk kebutuhan project.

    final email = isAdmin
        ? 'admin@tokoku.com'
        : 'user@tokoku.com';


    // ========================================================
    // STRUKTUR UTAMA HALAMAN
    // ========================================================

    return Scaffold(

      // Warna background utama halaman Profile.

      backgroundColor: const Color(0xFFF5F7FB),


      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(

        // Judul halaman.

        title: const Text(
          'Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        // Membuat judul berada di tengah AppBar.

        centerTitle: true,

        // Warna AppBar mengikuti warna primary berdasarkan role.

        backgroundColor: primary,

        // Warna teks dan icon pada AppBar dibuat putih.

        foregroundColor: Colors.white,

        // Menghilangkan efek elevation agar AppBar terlihat lebih flat.

        elevation: 0,
      ),


      // ========================================================
      // BODY PROFILE
      // ========================================================

      // SingleChildScrollView digunakan supaya halaman bisa
      // di-scroll jika kontennya lebih tinggi daripada layar.
      //
      // Ini berguna terutama pada perangkat dengan ukuran layar
      // yang berbeda-beda.

      body: SingleChildScrollView(
        child: Column(
          children: [

            // ====================================================
            // HEADER PROFILE
            // ====================================================

            // Container ini menjadi bagian header Profile.
            // Header menggunakan gradient berdasarkan role.

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(

                // Gradient menggunakan primary dan secondary.
                //
                // Karena warna tersebut ditentukan berdasarkan role,
                // tampilan Admin dan User otomatis berbeda.

                gradient: LinearGradient(
                  colors: [primary, secondary],
                ),

                // Hanya bagian bawah header yang dibuat membulat.

                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(35),
                ),
              ),

              child: Column(
                children: [

                  // =================================================
                  // AVATAR PROFILE
                  // =================================================

                  // CircleAvatar pertama berfungsi sebagai
                  // background putih di sekitar avatar.

                  CircleAvatar(
                    radius: 58,
                    backgroundColor: Colors.white,

                    // CircleAvatar kedua menjadi lingkaran
                    // warna utama yang berisi icon.

                    child: CircleAvatar(
                      radius: 53,
                      backgroundColor: primary,

                      child: Icon(

                        // Icon ditentukan berdasarkan role.
                        //
                        // Admin menggunakan icon admin.
                        // User menggunakan icon person.

                        isAdmin
                            ? Icons.admin_panel_settings_rounded
                            : Icons.person_rounded,

                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // =================================================
                  // USERNAME
                  // =================================================

                  // Username yang ditampilkan berasal dari
                  // data username yang diterima ProfileScreen.

                  Text(
                    username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // =================================================
                  // EMAIL
                  // =================================================

                  // Email ditampilkan berdasarkan role yang
                  // sebelumnya sudah ditentukan.

                  Text(
                    email,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // =================================================
                  // BADGE ROLE
                  // =================================================

                  // _badge() merupakan function reusable yang
                  // digunakan untuk membuat badge role.
                  //
                  // Icon juga ditentukan berdasarkan role.

                  _badge(
                    isAdmin
                        ? Icons.verified_rounded
                        : Icons.person_rounded,
                    role,
                  ),
                ],
              ),
            ),


            // ====================================================
            // INFORMASI AKUN
            // ====================================================

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Judul bagian informasi akun.

                  const Text(
                    'Informasi Akun',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),


                  // =================================================
                  // INFORMASI USERNAME
                  // =================================================

                  // Menampilkan username menggunakan widget _info().
                  //
                  // Kita cukup mengirim icon, judul, value, dan warna.

                  _info(
                    Icons.person_outline_rounded,
                    'Username',
                    username,
                    primary,
                  ),


                  // =================================================
                  // INFORMASI EMAIL
                  // =================================================

                  _info(
                    Icons.email_outlined,
                    'Email',
                    email,
                    secondary,
                  ),


                  // =================================================
                  // INFORMASI ROLE
                  // =================================================

                  _info(
                    Icons.badge_outlined,
                    'Role',
                    role,
                    primary,
                  ),

                  const SizedBox(height: 25),


                  // =================================================
                  // TOMBOL LOGOUT
                  // =================================================

                  // _button() digunakan supaya kita tidak perlu
                  // menulis struktur tombol berulang kali.
                  //
                  // Ketika tombol ditekan, function logout()
                  // akan dijalankan.

                  _button(
                    icon: Icons.logout_rounded,
                    text: 'Logout',
                    color: Colors.red,
                    onTap: () => logout(context),
                  ),

                  const SizedBox(height: 10),


                  // =================================================
                  // TOMBOL KEMBALI
                  // =================================================

                  // Tombol ini digunakan untuk kembali ke halaman
                  // sebelumnya, yaitu HomeScreen.
                  //
                  // Navigator.pop() mengambil halaman sebelumnya
                  // dari navigation stack.

                  _button(
                    icon: Icons.arrow_back_rounded,
                    text: 'Kembali',
                    color: primary,
                    outlined: true,
                    onTap: () => Navigator.pop(context),
                  ),

                  const SizedBox(height: 20),


                  // =================================================
                  // FOOTER
                  // =================================================

                  Center(
                    child: Text(
                      'Tokoku • Profile',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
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


  // ==========================================================
  // WIDGET BADGE ROLE
  // ==========================================================

  // Function _badge() digunakan untuk membuat tampilan badge role.
  //
  // Function ini menerima:
  // icon -> icon yang akan ditampilkan
  // text -> tulisan role
  //
  // Dengan function ini, tampilan badge bisa digunakan kembali
  // tanpa menulis struktur Container dan Row berulang kali.

  Widget _badge(
    IconData icon,
    String text,
  ) {

    return Container(

      // Memberikan jarak horizontal dan vertical di dalam badge.

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 7,
      ),

      decoration: BoxDecoration(

        // Background badge menggunakan warna putih transparan.

        color: Colors.white.withOpacity(.18),

        // Membuat badge berbentuk kapsul.

        borderRadius: BorderRadius.circular(30),

        // Memberikan border transparan di sekitar badge.

        border: Border.all(
          color: Colors.white.withOpacity(.3),
        ),
      ),

      child: Row(

        // Ukuran Row mengikuti ukuran isi badge,
        // bukan memenuhi seluruh lebar layar.

        mainAxisSize: MainAxisSize.min,

        children: [

          // Icon role.

          Icon(
            icon,
            color: Colors.white,
            size: 17,
          ),

          const SizedBox(width: 6),

          // Text role.

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // WIDGET INFORMASI AKUN
  // ==========================================================

  // Function _info() digunakan untuk membuat card informasi.
  //
  // Function ini menerima:
  // icon  -> icon informasi
  // title -> nama informasi
  // value -> isi informasi
  // color -> warna icon

  Widget _info(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {

    return Container(

      // Memberikan jarak antar card informasi.

      margin: const EdgeInsets.only(bottom: 10),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),

        // Memberikan shadow agar card terlihat sedikit terangkat.

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [

          // ======================================================
          // ICON INFORMASI
          // ======================================================

          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(

              // Background icon dibuat transparan berdasarkan
              // warna yang dikirim melalui parameter color.

              color: color.withOpacity(.1),

              borderRadius: BorderRadius.circular(13),
            ),

            child: Icon(
              icon,
              color: color,
              size: 23,
            ),
          ),

          const SizedBox(width: 13),


          // ======================================================
          // JUDUL DAN VALUE
          // ======================================================

          // Expanded digunakan supaya bagian teks mengambil
          // ruang yang tersedia tanpa menyebabkan overflow.

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Nama informasi seperti Username, Email, atau Role.

                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 3),

                // Nilai informasi yang sebenarnya.

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),


          // Icon chevron digunakan sebagai elemen dekoratif
          // untuk memberikan kesan bahwa card dapat dipilih.

          Icon(
            Icons.chevron_right_rounded,
            color: Colors.grey.shade400,
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // WIDGET BUTTON REUSABLE
  // ==========================================================

  // Function _button() digunakan untuk membuat tombol secara reusable.
  //
  // Daripada menulis kode ElevatedButton dan OutlinedButton
  // berkali-kali, kita membuat satu function yang dapat
  // menerima beberapa parameter.
  //
  // Parameter:
  // icon     -> icon tombol
  // text     -> teks tombol
  // color    -> warna tombol
  // onTap    -> fungsi yang dijalankan ketika tombol ditekan
  // outlined -> menentukan apakah tombol menggunakan outline
  //             atau menggunakan background penuh.

  Widget _button({
    required IconData icon,
    required String text,
    required Color color,
    required VoidCallback onTap,

    // Default outlined adalah false.
    //
    // Artinya jika parameter outlined tidak diberikan,
    // tombol akan menggunakan ElevatedButton.

    bool outlined = false,
  }) {

    return SizedBox(
      width: double.infinity,
      height: 52,

      // ========================================================
      // KONDISI BUTTON
      // ========================================================

      // Ternary operator digunakan untuk menentukan jenis button.
      //
      // Jika outlined == true:
      // menggunakan OutlinedButton.
      //
      // Jika outlined == false:
      // menggunakan ElevatedButton.

      child: outlined

          // ====================================================
          // OUTLINED BUTTON
          // ====================================================

          ? OutlinedButton.icon(

              // Function yang dijalankan ketika tombol ditekan.

              onPressed: onTap,

              // Icon tombol.

              icon: Icon(icon),

              // Text tombol.

              label: Text(
                text,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              style: OutlinedButton.styleFrom(

                // Warna teks dan icon.

                foregroundColor: color,

                // Border tombol.

                side: BorderSide(
                  color: color,
                  width: 1.5,
                ),

                // Membuat sudut tombol membulat.

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            )

          // ====================================================
          // ELEVATED BUTTON
          // ====================================================

          : ElevatedButton.icon(

              // Function yang dijalankan ketika tombol ditekan.

              onPressed: onTap,

              // Icon tombol.

              icon: Icon(icon),

              // Text tombol.

              label: Text(
                text,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              style: ElevatedButton.styleFrom(

                // Background button menggunakan warna
                // yang diberikan melalui parameter color.

                backgroundColor: color,

                // Warna icon dan teks dibuat putih.

                foregroundColor: Colors.white,

                // Memberikan sedikit efek elevation.

                elevation: 3,

                // Membuat sudut tombol membulat.

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
    );
  }
}