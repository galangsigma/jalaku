import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../fisher/upload_catch_screen.dart';

// ====== GLOBAL COLORS ======
const Color kPrimaryColor = Color(0xFF005A9C);
const Color kBackgroundLight = Color(0xFFF5F7F8);
const Color kSuccessColor = Color(0xFF28A745);
const Color kWarningColor = Color(0xFFFFC107);
const Color kDangerColor = Color(0xFFE74C3C);
const Color kTextPrimary = Color(0xFF111618);
const Color kTextSecondary = Color(0xFF888888);
const Color kBorderColor = Color(0xFFDEE2E6);

class FisherDashboardScreen extends StatefulWidget {
  const FisherDashboardScreen({super.key});

  @override
  State<FisherDashboardScreen> createState() => _FisherDashboardScreenState();
}

class _FisherDashboardScreenState extends State<FisherDashboardScreen> {
  // segmented status: 0 = Di Darat, 1 = Sedang Melaut
  int _statusIndex = 1;

  // bottom nav: 0=Beranda, 1=Keselamatan, 2=Unggahan, 3=Profil
  int _bottomNavIndex = 0;

  // dummy data unggahan untuk demo
  final List<Map<String, String>> _uploads = const [
    {
      'name': 'Ikan Tongkol Segar',
      'price': '55.000',
      'stock': '25 kg',
      'status': 'Tersedia',
      'location': 'Pelabuhan Muara Angke',
    },
    {
      'name': 'Cumi-cumi Segar',
      'price': '80.000',
      'stock': '15 kg',
      'status': 'Tersedia',
      'location': 'Dermaga Sunda Kelapa',
    },
    {
      'name': 'Ikan Kembung',
      'price': '35.000',
      'stock': 'Habis',
      'status': 'Habis',
      'location': 'TPI Cilincing',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: kBackgroundLight,

        // ===== BOTTOM NAVIGATION BAR =====
        bottomNavigationBar: Container(
          height: 80,
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Color(0xFFEEEEEE)),
            ),
          ),
          child: Row(
            children: [
              BottomNavItem(
                index: 0,
                currentIndex: _bottomNavIndex,
                icon: Icons.home,
                label: "Beranda",
                isBold: true,
                activeColor: kPrimaryColor,
                onTap: () {
                  setState(() => _bottomNavIndex = 0);
                },
              ),
              BottomNavItem(
                index: 1,
                currentIndex: _bottomNavIndex,
                icon: Icons.health_and_safety,
                label: "Keselamatan",
                onTap: () {
                  setState(() => _bottomNavIndex = 1);
                },
              ),
              BottomNavItem(
                index: 2,
                currentIndex: _bottomNavIndex,
                icon: Icons.inventory_2,
                label: "Unggahan",
                onTap: () {
                  setState(() => _bottomNavIndex = 2);
                },
              ),
              BottomNavItem(
                index: 3,
                currentIndex: _bottomNavIndex,
                icon: Icons.person,
                label: "Profil",
                onTap: () {
                  setState(() => _bottomNavIndex = 3);
                },
              ),
            ],
          ),
        ),

        // ===== BODY =====
        body: SafeArea(
          child: Column(
            children: [
              _buildTopAppBar(textTheme),

              Expanded(
                child: IndexedStack(
                  index: _bottomNavIndex,
                  children: [
                    _buildDashboardPage(textTheme),   // 0: Beranda
                    _buildSafetyPage(textTheme),      // 1: Keselamatan
                    _buildUploadsPage(textTheme),     // 2: Unggahan
                    const FisherProfilePage(),        // 3: Profil
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ====== TOP APP BAR (judul sesuai tab) ======
  Widget _buildTopAppBar(TextTheme textTheme) {
    String title = "Dashboard Nelayan";
    String? subtitle;

    switch (_bottomNavIndex) {
      case 0:
        title = "Dashboard Nelayan";
        subtitle = "Ringkasan aktivitas & cuaca hari ini";
        break;
      case 1:
        title = "Keselamatan & Cuaca";
        subtitle = "Pantau kondisi laut dan tombol SOS";
        break;
      case 2:
        title = "Unggahan Saya";
        subtitle = "Daftar hasil tangkapan yang sudah diunggah";
        break;
      case 3:
        title = "Profil Saya";
        subtitle = "Data akun dan identitas nelayan";
        break;
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // bisa dipakai nanti untuk tombol menu
          const SizedBox(width: 40, height: 40),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: kTextPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: kTextSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 40, height: 40),
        ],
      ),
    );
  }

  // ====== PAGE 0: DASHBOARD (BERANDA) ======
  Widget _buildDashboardPage(TextTheme textTheme) {
    final bool isMelaut = _statusIndex == 1;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header sapaan + status
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Halo, Bambang 👋",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: kTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Semoga laut hari ini bersahabat.",
                      style: textTheme.bodySmall?.copyWith(
                        color: kTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isMelaut
                      ? const Color(0xFFE3F2FD)
                      : const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    Icon(
                      isMelaut ? Icons.sailing : Icons.home,
                      size: 16,
                      color: isMelaut
                          ? const Color(0xFF1976D2)
                          : const Color(0xFF2E7D32),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isMelaut ? "Sedang Melaut" : "Di Darat",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isMelaut
                            ? const Color(0xFF1976D2)
                            : const Color(0xFF2E7D32),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Switch status Di Darat / Sedang Melaut (lebih rapi)
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: kBorderColor),
            ),
            child: Row(
              children: [
                StatusToggleChip(
                  index: 0,
                  currentIndex: _statusIndex,
                  icon: Icons.house,
                  label: "Di Darat",
                  onTap: () {
                    setState(() => _statusIndex = 0);
                  },
                ),
                StatusToggleChip(
                  index: 1,
                  currentIndex: _statusIndex,
                  icon: Icons.directions_boat,
                  label: "Sedang Melaut",
                  onTap: () {
                    setState(() => _statusIndex = 1);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Kartu ringkasan (grid 2 kolom)
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: "Pendapatan Bulan Ini",
                  value: "Rp 5.250.000",
                  valueColor: kSuccessColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: "Pesanan Hari Ini",
                  value: "3",
                  valueColor: kPrimaryColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Aksi cepat
          Text(
            "Aksi Cepat",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 1,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const UploadCatchScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_a_photo, size: 18),
                    label: const Text(
                      "Unggah Tangkapan",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kTextPrimary,
                      side: const BorderSide(color: kBorderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      setState(() => _bottomNavIndex = 2); // ke tab Unggahan
                    },
                    icon: const Icon(Icons.inventory_2, size: 18),
                    label: const Text(
                      "Lihat Unggahan",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Peringatan cuaca
          Text(
            "Peringatan Cuaca",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: kWarningColor.withOpacity(0.12),
              border: Border.all(color: kWarningColor.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: kWarningColor.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.thunderstorm,
                    color: kWarningColor,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Gelombang Tinggi di Perairan Utara",
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF7A5B00),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "BMKG: Waspadai angin kencang, kapal kecil disarankan tidak melaut.",
                        style: textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF856404),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Diperbarui 15 menit lalu",
                        style: textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF6C757D),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Aktivitas terbaru
          Text(
            "Aktivitas Terbaru",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Column(
            children: const [
              ActivityItem(
                icon: Icons.receipt_long,
                iconBgColor: Color(0x3328A745),
                iconColor: kSuccessColor,
                title: "Pesanan baru dari Budi",
                subtitle: "#124 - Ikan Kembung (10 kg)",
                time: "Baru saja",
              ),
              SizedBox(height: 8),
              ActivityItem(
                icon: Icons.cloud_upload,
                iconBgColor: Color(0x33005A9C),
                iconColor: kPrimaryColor,
                title: "Berhasil mengunggah Ikan Tongkol",
                subtitle: "Stok: 25 kg | Rp 55.000/kg",
                time: "10 menit lalu",
              ),
              SizedBox(height: 8),
              ActivityItem(
                icon: Icons.payments,
                iconBgColor: Color(0x3328A745),
                iconColor: kSuccessColor,
                title: "Pembayaran diterima",
                subtitle: "Pesanan #123 | Rp 150.000",
                time: "1 jam lalu",
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ====== PAGE 1: KESELAMATAN ======
  Widget _buildSafetyPage(TextTheme textTheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Weather alert
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: kDangerColor.withOpacity(0.08),
              border: Border.all(color: kDangerColor.withOpacity(0.5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.thunderstorm,
                  color: kDangerColor,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "PERINGATAN CUACA BURUK",
                        style: textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: kDangerColor,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Potensi gelombang tinggi & angin kencang di Perairan Utara.",
                        style: textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF1F2933),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Sumber: BMKG • Diperbarui 10 menit lalu",
                        style: textTheme.bodySmall?.copyWith(
                          color: kTextSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // SOS big button
          Text(
            "Tombol Darurat",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Tekan lama tombol di bawah jika dalam keadaan darurat.\nLokasi terakhir akan dikirim ke kontak darurat.",
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onLongPress: () {
              // TODO: trigger SOS
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Sinyal SOS terkirim (demo)."),
                ),
              );
            },
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kDangerColor,
                boxShadow: [
                  BoxShadow(
                    color: kDangerColor.withOpacity(0.5),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.7),
                      width: 4,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "SOS",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text(
            "Tekan & tahan selama 2 detik untuk mengirim SOS (simulasi).",
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              color: kTextSecondary,
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 32),

          // Contact & location card
          Text(
            "Informasi Darurat",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kBorderColor),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.account_circle,
                        color: kPrimaryColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      "Istri - 0812 3456 7890",
                      style: textTheme.bodyMedium?.copyWith(
                        color: kTextPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Divider(color: Colors.grey.shade200, height: 1),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_on,
                        color: kPrimaryColor, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "-6.1754° S, 106.8272° E",
                            style: textTheme.bodyMedium?.copyWith(
                              color: kTextPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Lokasi terakhir diperbarui 5 menit lalu.",
                            style: textTheme.bodySmall?.copyWith(
                              color: kTextSecondary,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ====== PAGE 2: UNGGAHAN ======
  Widget _buildUploadsPage(TextTheme textTheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Daftar Unggahan",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Ini adalah contoh hasil tangkapan yang sudah kamu unggah ke Jalaku.",
            style: textTheme.bodySmall?.copyWith(
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 16),
          ..._uploads.map((item) {
            final bool isAvailable = item['status'] == 'Tersedia';
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: kBorderColor),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.blueGrey.shade50,
                      ),
                      child: Icon(
                        Icons.set_meal,
                        color: kPrimaryColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: kTextPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "${item['location']}",
                            style: textTheme.bodySmall?.copyWith(
                              color: kTextSecondary,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                "Rp ${item['price']} / kg",
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: kPrimaryColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Stok: ${item['stock']}",
                                style: textTheme.bodySmall?.copyWith(
                                  color: kTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isAvailable
                            ? const Color(0xFFE8F5E9)
                            : const Color(0xFFFFEBEE),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        item['status'] ?? '',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isAvailable
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFFC62828),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

// =============================================================
//  PROFIL NELAYAN PAGE (TAB PROFIL)
// =============================================================

class FisherProfilePage extends StatelessWidget {
  const FisherProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    const Color profilePrimary = Color(0xFF005792);
    const Color profileBackgroundLight = Color(0xFFF8F9FA);
    const Color textMain = Color(0xFF333333);
    const Color textSecondary = Color(0xFF6C757D);

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Container(
        color: profileBackgroundLight,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: NetworkImage(
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuDQNQ6AHXeTxdLq_ZO7cT_P7jFYdq5p3ihVeXm88RvOsZ5nxr3K_t8chXPd_R35bM4ozB04LRgdko47e0ginpG4u3-M-tZjqF7GRdpQxvDok2jSZMK0KfYbmsSTpuOipZo4_0Vs7VFP88KfpSxLSA_1tB2Jl8dgPOWee3bs3fCQvwSLpKxIaTmwPN1NSdz8rwAUhWTIPlK5TtyY4CeE9_lnwUBFHyNBU0JCpSyuiPEVjNgmeCxtOT0v9bBQT6JFDt8ocQBUlDeQWiru",
                    ),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Bambang Sutrisno",
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textMain,
                  letterSpacing: -0.015,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 16,
                    color: textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "Pelabuhan Muara Angke, Jakarta",
                    style: textTheme.bodySmall?.copyWith(
                      color: textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.phone,
                    size: 16,
                    color: textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "0812-xxxx-xxxx",
                    style: textTheme.bodySmall?.copyWith(
                      color: textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Edit profil
                        },
                        icon: const Icon(Icons.edit,
                            size: 18, color: textMain),
                        label: const Text(
                          "Edit Profil",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: textMain,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: kBorderColor),
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // TODO: riwayat penjualan
                        },
                        icon: const Icon(
                          Icons.receipt_long,
                          size: 18,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Riwayat Penjualan",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: profilePrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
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

// =============================================================
//  WIDGET KECIL2 (STATUS TOGGLE, STAT CARD, ACTIVITY, BOTTOM NAV)
// =============================================================

class StatusToggleChip extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const StatusToggleChip({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == currentIndex;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: isActive ? Colors.white : Colors.transparent,
            boxShadow: isActive
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isActive ? kTextPrimary : kTextSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                  isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? kTextPrimary : kTextSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color valueColor;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        border: const Border.fromBorderSide(
          BorderSide(color: kBorderColor),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.workSans(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.workSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class ActivityItem extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;

  const ActivityItem({
    super.key,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorderColor.withOpacity(0.8)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.workSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kTextPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.workSans(
                    fontSize: 11,
                    color: kTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: GoogleFonts.workSans(
              fontSize: 11,
              color: kTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData icon;
  final String label;
  final bool isBold;
  final Color activeColor;
  final VoidCallback onTap;

  const BottomNavItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.label,
    this.isBold = false,
    this.activeColor = kPrimaryColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == currentIndex;
    final Color inactiveColor = Colors.grey.shade500;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? activeColor : inactiveColor,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.workSans(
                fontSize: 11,
                fontWeight:
                isBold && isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
