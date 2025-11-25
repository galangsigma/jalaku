import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'consumer_marketplace_screen.dart';

class ConsumerOrdersScreen extends StatefulWidget {
  const ConsumerOrdersScreen({super.key});

  @override
  State<ConsumerOrdersScreen> createState() => _ConsumerOrdersScreenState();
}

class _ConsumerOrdersScreenState extends State<ConsumerOrdersScreen> {
  int _segmentIndex = 0; // 0 = Pesanan Aktif, 1 = Riwayat
  int _bottomIndex = 2;  // 0=Beranda,1=Cari,2=Pesanan,3=Profil

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF0077B6);
    const Color backgroundLight = Color(0xFFF7F5F2);
    const Color textLight = Color(0xFF333333);

    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: backgroundLight,
        body: SafeArea(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 480),
              color: backgroundLight,
              child: Column(
                children: [
                  // AppBar
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: backgroundLight.withOpacity(0.9),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: textLight,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "Aktivitas Pesanan",
                            textAlign: TextAlign.center,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: textLight,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 48,
                        ),
                      ],
                    ),
                  ),

                  // Segmented control
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: Row(
                        children: [
                          _segmentButton(
                            index: 0,
                            currentIndex: _segmentIndex,
                            label: "Pesanan Aktif",
                            activeColor: primary,
                          ),
                          _segmentButton(
                            index: 1,
                            currentIndex: _segmentIndex,
                            label: "Riwayat",
                            activeColor: primary,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // List
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                      children: [
                        if (_segmentIndex == 0) ...[
                          _orderCard(
                            date: "22 Okt 2023",
                            id: "JALAKU-102345",
                            statusLabel: "Dikirim",
                            statusColor: const Color(0xFFFF6B6B),
                            fisherName: "Warung Ikan Pak Jaya",
                            total: "Rp 125.000",
                            textTheme: textTheme,
                          ),
                        ],
                        if (_segmentIndex == 1) ...[
                          _orderCard(
                            date: "18 Okt 2023",
                            id: "JALAKU-102298",
                            statusLabel: "Selesai",
                            statusColor: Colors.green,
                            fisherName: "Ikan Segar Bu Wati",
                            total: "Rp 85.000",
                            textTheme: textTheme,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Bottom nav
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            border: const Border(
              top: BorderSide(color: Color(0xFFE5E7EB)),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 64,
              child: Row(
                children: [
                  _bottomItem(
                    index: 0,
                    currentIndex: _bottomIndex,
                    icon: Icons.home,
                    label: "Beranda",
                    primaryColor: primary,
                    onTap: () {
                      setState(() => _bottomIndex = 0);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ConsumerMarketplaceScreen(),
                        ),
                      );
                    },
                  ),
                  _bottomItem(
                    index: 1,
                    currentIndex: _bottomIndex,
                    icon: Icons.search,
                    label: "Cari",
                    primaryColor: primary,
                    onTap: () {
                      setState(() => _bottomIndex = 1);
                      // TODO: nanti halaman cari
                    },
                  ),
                  _bottomItem(
                    index: 2,
                    currentIndex: _bottomIndex,
                    icon: Icons.receipt_long,
                    label: "Pesanan",
                    primaryColor: primary,
                    isBold: true,
                    filled: true,
                    onTap: () {
                      setState(() => _bottomIndex = 2);
                      // sudah di halaman ini
                    },
                  ),
                  _bottomItem(
                    index: 3,
                    currentIndex: _bottomIndex,
                    icon: Icons.person,
                    label: "Profil",
                    primaryColor: primary,
                    onTap: () {
                      setState(() => _bottomIndex = 3);
                      // TODO: nanti halaman profil
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==== widgets kecil ====

  Widget _segmentButton({
    required int index,
    required int currentIndex,
    required String label,
    required Color activeColor,
  }) {
    final bool isActive = index == currentIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => _segmentIndex = index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? activeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isActive ? Colors.white : Colors.grey.shade700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _orderCard({
    required String date,
    required String id,
    required String statusLabel,
    required Color statusColor,
    required String fisherName,
    required String total,
    required TextTheme textTheme,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // top row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "ID: $id",
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF333333),
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          Divider(color: Colors.grey.shade200, height: 1),
          const SizedBox(height: 10),

          Text(
            "Nelayan",
            style: textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            fisherName,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: const Color(0xFF333333),
            ),
          ),

          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total",
                style: textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade500,
                ),
              ),
              Text(
                total,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0077B6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomItem({
    required int index,
    required int currentIndex,
    required IconData icon,
    required String label,
    required Color primaryColor,
    bool isBold = false,
    bool filled = false,
    required VoidCallback onTap,
  }) {
    final bool isActive = index == currentIndex;
    final Color activeColor = primaryColor;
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
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.workSans(
                fontSize: 11,
                fontWeight:
                isActive && isBold ? FontWeight.bold : FontWeight.w500,
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
