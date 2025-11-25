import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Kalau kamu taruh di file terpisah dan butuh warna global,
// kamu bisa copy warna ini atau import dari file lain.
const Color kProfilePrimary = Color(0xFF005792);
const Color kProfileBackgroundLight = Color(0xFFF8F9FA);
const Color kTextMain = Color(0xFF333333);
const Color kTextSecondary = Color(0xFF6C757D);

class FisherProfilePage extends StatelessWidget {
  const FisherProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Container(
        color: kProfileBackgroundLight,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 8),

                // Foto + nama + info
                Column(
                  children: [
                    // Foto profil
                    Container(
                      width: 128,
                      height: 128,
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

                    // Nama
                    Text(
                      "Bambang Sutrisno",
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: kTextMain,
                        letterSpacing: -0.015,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Lokasi
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 18,
                          color: kTextSecondary,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            "Pelabuhan Muara Angke, Jakarta",
                            style: textTheme.bodyMedium?.copyWith(
                              color: kTextSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Telepon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 18,
                          color: kTextSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "0812-xxxx-xxxx",
                          style: textTheme.bodyMedium?.copyWith(
                            color: kTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Tombol Edit Profil & Riwayat Penjualan
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmall = constraints.maxWidth < 480;
                    if (isSmall) {
                      return Column(
                        children: [
                          _buildEditProfileButton(),
                          const SizedBox(height: 12),
                          _buildHistoryButton(),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(child: _buildEditProfileButton()),
                          const SizedBox(width: 12),
                          Expanded(child: _buildHistoryButton()),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEditProfileButton() {
    return SizedBox(
      height: 48,
      child: OutlinedButton.icon(
        onPressed: () {
          // TODO: aksi edit profil
        },
        icon: const Icon(Icons.edit, size: 18, color: kTextMain),
        label: const Text(
          "Edit Profil",
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: kTextMain,
            fontWeight: FontWeight.bold,
            fontSize: 14,
            letterSpacing: 0.015,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: kProfileBackgroundLight,
          side: const BorderSide(color: Color(0xFFDEE2E6)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryButton() {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          // TODO: buka riwayat penjualan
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
            letterSpacing: 0.015,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: kProfilePrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
    );
  }
}
