import 'package:flutter/material.dart';
// Import main.dart untuk akses AppColors jika diperlukan,
// tapi di sini saya definisikan ulang constanta yang relevan agar file ini mandiri.

// --- KONSTANTA LOKAL UNTUK HOME PAGE ---
class HomeColors {
  static const Color backgroundCream = Color(0xFFFFF8F4);
  static const Color gradientStart = Color(0xFFFF8C42);
  static const Color gradientEnd = Color(0xFFFF3E8D);
  static const Color textDark = Color(0xFF2D3436);
  static const Color textGrey = Color(0xFF636E72);
  static const Color textLightGrey = Color(0xFFB2B2B2);
  // Warna Latar Belakang Kartu
  static const Color cardStudentBg = Color(0xFFFFF3E0); // Oranye muda
  static const Color cardCompanyBg = Color(0xFFF3E5F5); // Ungu muda
  static const Color cardDeptBg = Color(0xFFE3F2FD); // Biru muda
}

class HomeTextStyles {
  static const TextStyle heroTitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 56,
    fontWeight: FontWeight.bold,
    color: HomeColors.textDark,
    height: 1.2,
  );
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: HomeColors.textDark,
  );
  static const TextStyle body = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    color: HomeColors.textGrey,
    height: 1.6,
  );
  static const TextStyle cardTitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: HomeColors.textDark,
  );
  static const TextStyle cardSubtitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: HomeColors.textGrey,
  );
}

// --- WIDGET HELPER: TOMBOL BERGRADASI ---
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double height;

  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height = 45,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [HomeColors.gradientStart, HomeColors.gradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: HomeColors.gradientStart.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Poppins',
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ================= STRUKTUR HALAMAN UTAMA =================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeColors.backgroundCream,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            NavBar(),
            HeroSection(),
            StatsSection(),
            WhoCanUseSection(),
            Footer(),
          ],
        ),
      ),
    );
  }
}

// ================= BAGIAN 1: HERO SECTION (Teks Utama + Gambar 3D) =================
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(80, 40, 80, 60),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Kolom Teks Kiri
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "UC HUB —",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: HomeColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                // RichText untuk highlight warna pink
                RichText(
                  text: TextSpan(
                    style: HomeTextStyles.heroTitle,
                    children: const [
                      TextSpan(
                        text: "Find Your ",
                        style: TextStyle(color: HomeColors.gradientStart),
                      ), // Warna Oranye/Pink
                      TextSpan(text: "Best\nOpportunity Now."),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "The centralized platform for Universitas Ciputra students to find internships & jobs, connect with top companies, and develop your dream career.",
                  style: HomeTextStyles.body,
                ),
                const SizedBox(height: 40),
                // Search Bar Besar
                const SearchBarSection(),
              ],
            ),
          ),
          const SizedBox(width: 40),
          // Kolom Gambar Kanan (Placeholder 3D Illustration)
          Expanded(
            flex: 5,
            // Menggunakan URL gambar placeholder yang mirip dengan desain
            child: Image.network(
              'https://cdni.iconscout.com/illustration/premium/thumb/online-learning-illustration-download-in-svg-png-gif-file-formats--education-study-school-student-pack-illustrations-4537771.png',
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      HomeColors.gradientStart.withOpacity(0.5),
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.image_not_supported,
                size: 100,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= BAGIAN 2: SEARCH BAR SECTION =================
class SearchBarSection extends StatelessWidget {
  const SearchBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          Icon(Icons.search, color: Colors.grey[400]),
          const SizedBox(width: 15),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Job title, position, or keyword...",
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontFamily: 'Poppins',
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            height: 30,
            width: 1,
            color: Colors.grey[200],
          ), // Pemisah Vertikal
          const SizedBox(width: 20),
          Icon(Icons.location_on_outlined, color: Colors.grey[400]),
          const SizedBox(width: 15),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Location or remote",
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontFamily: 'Poppins',
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(width: 10),
          GradientButton(
            text: "Search",
            onPressed: () {},
            width: 120,
            height: 55,
          ),
        ],
      ),
    );
  }
}

// ================= BAGIAN 3: STATS SECTION (Students Joined) =================
class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80.0, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end, // Rata kanan
        children: [
          // Tumpukan Avatar Mahasiswa (Placeholder)
          SizedBox(
            width: 100,
            height: 40,
            child: Stack(
              children: [
                for (int i = 0; i < 4; i++)
                  Positioned(
                    left: i * 20.0,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/100?img=${i + 10}',
                        ), // Gambar placeholder
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                color: HomeColors.textGrey,
              ),
              children: [
                TextSpan(
                  text: "2,500+ students",
                  style: TextStyle(
                    color: HomeColors.gradientStart,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(text: " already joined"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= BAGIAN 4: WHO CAN USE SECTION (Tiga Kartu) =================
class WhoCanUseSection extends StatelessWidget {
  const WhoCanUseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80),
      width: double.infinity,
      // Background gradasi halus di bagian ini (opsional, sesuai gambar ada sedikit glow ungu)
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            HomeColors.backgroundCream,
            Colors.purple.withOpacity(0.05),
            HomeColors.backgroundCream,
          ],
        ),
      ),
      child: Column(
        children: [
          const Text("Who Can Use UC HUB?", style: HomeTextStyles.sectionTitle),
          const SizedBox(height: 16),
          const Text(
            "A platform designed for everyone in the Universitas Ciputra ecosystem",
            textAlign: TextAlign.center,
            style: HomeTextStyles.body,
          ),
          const SizedBox(height: 60),

          // Row untuk Tiga Kartu
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 80.0),
            child: Row(
              children: [
                // KARTU 1: STUDENT (Dengan Navigasi)
                Expanded(
                  child: _UserTypeCard(
                    bgColor: HomeColors.cardStudentBg,
                    icon: Icons.person_outline,
                    iconBgGradient: const LinearGradient(
                      colors: [Color(0xFFFF9A44), Color(0xFFFC6076)],
                    ),
                    title: "Student",
                    subtitle: "Job Seeker",
                    description:
                        "Find the best internships & job opportunities",
                    // --- NAVIGASI KE LISTJOB.DART DI SINI ---
                    onPressed: () {
                      Navigator.pushNamed(context, '/job-list');
                    },
                  ),
                ),
                const SizedBox(width: 30), // Jarak antar kartu
                // KARTU 2: COMPANY
                Expanded(
                  child: _UserTypeCard(
                    bgColor: HomeColors.cardCompanyBg,
                    icon: Icons.business,
                    iconBgGradient: const LinearGradient(
                      colors: [Color(0xFFB6CEFC), Color(0xFF9785FC)],
                    ),
                    title: "Company",
                    subtitle: "Employer",
                    description: "Recruit top talents from UC students",
                    onPressed: () {
                      debugPrint("Company clicked");
                    },
                  ),
                ),
                const SizedBox(width: 30),

                // KARTU 3: UC DEPARTMENT
                Expanded(
                  child: _UserTypeCard(
                    bgColor: HomeColors.cardDeptBg,
                    icon: Icons.apartment,
                    iconBgGradient: const LinearGradient(
                      colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                    ),
                    title: "UC Department",
                    subtitle: "Internal Unit",
                    description: "Manage internal internship programs",
                    onPressed: () {
                      debugPrint("Dept clicked");
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Widget Helper untuk Kartu Pengguna
class _UserTypeCard extends StatelessWidget {
  final Color bgColor;
  final IconData icon;
  final Gradient iconBgGradient;
  final String title;
  final String subtitle;
  final String description;
  final VoidCallback onPressed;

  const _UserTypeCard({
    required this.bgColor,
    required this.icon,
    required this.iconBgGradient,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Ikon Bergradasi
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: iconBgGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: iconBgGradient.colors.first.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 40),
          ),
          const SizedBox(height: 30),
          Text(title, style: HomeTextStyles.cardTitle),
          const SizedBox(height: 8),
          Text(subtitle, style: HomeTextStyles.cardSubtitle),
          const SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: HomeTextStyles.body.copyWith(fontSize: 15),
          ),
          const SizedBox(height: 40),
          // Tombol Get Started (Menggunakan style gradasi yang sesuai dengan kartunya)
          Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              gradient: iconBgGradient, // Menggunakan gradasi ikon kartu
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: iconBgGradient.colors.first.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Text(
                "Get Started",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= NAVBAR & FOOTER (REUSABLE - SAMA SEPERTI LISTJOB.DART) =================
class NavBar extends StatelessWidget {
  const NavBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 80.0,
        vertical: 30.0,
      ), // Padding sedikit lebih besar untuk homepage
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [HomeColors.gradientStart, HomeColors.gradientEnd],
              ),
              shape: BoxShape.circle,
            ),
            child: const Text(
              "UC",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            "UC HUB",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: HomeColors.textDark,
            ),
          ),
          const Spacer(),
          _navLink("Home", isActive: true), // Home aktif
          _navLink("Features"),
          _navLink("How it Works"),
          _navLink("About"),
          const SizedBox(width: 40),
          TextButton(
            onPressed: () {},
            child: const Text(
              "Login",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: HomeColors.textDark,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 20),
          GradientButton(
            text: "Sign Up Now",
            onPressed: () {},
            width: 150,
            height: 50,
          ),
        ],
      ),
    );
  }

  Widget _navLink(String text, {bool isActive = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? HomeColors.gradientStart : HomeColors.textDark,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(80, 80, 80, 40),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                HomeColors.gradientStart,
                                HomeColors.gradientEnd,
                              ],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            "UC",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "UC HUB",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Platform job & internship\nuntuk mahasiswa\nUniversitas Ciputra.",
                      style: TextStyle(color: HomeColors.textGrey, height: 1.5),
                    ),
                  ],
                ),
              ),
              _footerLinkColumn("Platform", [
                "For Students",
                "For Companies",
                "For Departments",
              ]),
              _footerLinkColumn("Resources", [
                "Help Center",
                "Career Guide",
                "Blog",
              ]),
              _footerLinkColumn("Legal", ["Privacy", "Terms", "Contact"]),
            ],
          ),
          const SizedBox(height: 80),
          Divider(color: Colors.grey[200]),
          const SizedBox(height: 40),
          const Text(
            "© 2025 UC HUB — Universitas Ciputra. All rights reserved.",
            style: TextStyle(color: HomeColors.textLightGrey),
          ),
        ],
      ),
    );
  }

  Widget _footerLinkColumn(String title, List<String> links) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 25),
          ...links.map(
            (link) => Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                link,
                style: const TextStyle(
                  color: HomeColors.textGrey,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
