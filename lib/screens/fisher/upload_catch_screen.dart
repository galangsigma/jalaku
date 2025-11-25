import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ===== GLOBAL COLORS (biar bisa dipakai di mana saja di file ini) =====
const Color primaryColor = Color(0xFF005A9C);
const Color secondaryColor = Color(0xFF48A9A6);
const Color backgroundLight = Color(0xFFF0F2F5);
const Color neutralDark = Color(0xFF333333);
const Color neutralLight = Color(0xFFF0F2F5);
const Color neutralBorder = Color(0xFFDBE2E6);
const Color neutralText = Color(0xFF607C8A);

class UploadCatchScreen extends StatefulWidget {
  const UploadCatchScreen({super.key});

  @override
  State<UploadCatchScreen> createState() => _UploadCatchScreenState();
}

class _UploadCatchScreenState extends State<UploadCatchScreen> {
  final TextEditingController _namaProdukController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();
  final TextEditingController _stokController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();

  String? _jenisIkan;
  bool _tersediaSekarang = true;

  @override
  void dispose() {
    _namaProdukController.dispose();
    _hargaController.dispose();
    _stokController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _simpanDraft() {
    // TODO: simpan draft ke local / backend
  }

  void _pilihFoto() {
    // TODO: implementasi pilih foto (image_picker, dll)
  }

  void _unggahTangkapan() {
    // TODO: validasi form + kirim ke backend
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    InputDecoration inputDecoration({
      String? hintText,
      Widget? prefix,
      Widget? suffix,
    }) {
      return InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color: neutralText,
          fontSize: 14,
        ),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: neutralBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: neutralBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor),
        ),
        prefixIcon: prefix != null
            ? Padding(
          padding: const EdgeInsets.only(left: 12, right: 4),
          child: prefix,
        )
            : null,
        prefixIconConstraints:
        const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: suffix != null
            ? Padding(
          padding: const EdgeInsets.only(right: 12, left: 4),
          child: suffix,
        )
            : null,
        suffixIconConstraints:
        const BoxConstraints(minWidth: 0, minHeight: 0),
      );
    }

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: backgroundLight,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: neutralDark),
            onPressed: () => Navigator.of(context).pop(),
          ),
          centerTitle: true,
          title: const Text(
            "Tambah Produk",
            style: TextStyle(
              color: neutralDark,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            TextButton(
              onPressed: _simpanDraft,
              child: const Text(
                "Simpan Draft",
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================== IMAGE UPLOADER ==================
                Container(
                  color: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Foto Ikan",
                        style: TextStyle(
                          color: neutralDark,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: neutralBorder,
                            // di HTML dashed, di Flutter default solid
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.add_a_photo,
                              size: 48,
                              color: primaryColor,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Unggah Foto Ikan",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: neutralDark,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Ambil foto atau pilih dari galeri Anda",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: neutralText,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 40,
                              child: ElevatedButton(
                                onPressed: _pilihFoto,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: neutralLight,
                                  foregroundColor: neutralDark,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  "Pilih Foto",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // ================== FORM FIELDS ==================
                Container(
                  color: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nama Produk
                      const Text(
                        "Nama Produk",
                        style: TextStyle(
                          color: neutralDark,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _namaProdukController,
                        decoration: inputDecoration(
                          hintText: "Contoh: Ikan Tongkol Segar",
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Jenis Ikan
                      const Text(
                        "Jenis Ikan",
                        style: TextStyle(
                          color: neutralDark,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        decoration: inputDecoration(),
                        value: _jenisIkan,
                        hint: const Text(
                          "Pilih Jenis Ikan",
                          style: TextStyle(
                            color: neutralText,
                            fontSize: 14,
                          ),
                        ),
                        items: const [
                          "Ikan Air Laut",
                          "Ikan Air Tawar",
                          "Kerang",
                          "Udang & Kepiting",
                          "Lainnya",
                        ].map((e) {
                          return DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setState(() {
                            _jenisIkan = val;
                          });
                        },
                      ),
                      const SizedBox(height: 16),

                      // Harga & Stok (responsive)
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isSmall = constraints.maxWidth < 500;
                          if (isSmall) {
                            return Column(
                              children: [
                                _buildHargaField(inputDecoration),
                                const SizedBox(height: 12),
                                _buildStokField(inputDecoration),
                              ],
                            );
                          } else {
                            return Row(
                              children: [
                                Expanded(
                                  child: _buildHargaField(inputDecoration),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildStokField(inputDecoration),
                                ),
                              ],
                            );
                          }
                        },
                      ),

                      const SizedBox(height: 16),

                      // Deskripsi
                      const Text(
                        "Deskripsi Tambahan (Opsional)",
                        style: TextStyle(
                          color: neutralDark,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _deskripsiController,
                        maxLines: 4,
                        minLines: 3,
                        decoration: inputDecoration(
                          hintText:
                          "Contoh: Ukuran ikan sedang, hasil tangkapan pagi ini.",
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Tersedia Sekarang (Switch)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Tersedia Sekarang",
                            style: TextStyle(
                              color: neutralDark,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Switch(
                            value: _tersediaSekarang,
                            onChanged: (val) {
                              setState(() {
                                _tersediaSekarang = val;
                              });
                            },
                            activeColor: Colors.white, // thumb
                            activeTrackColor: secondaryColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // ================== BOTTOM BUTTON ==================
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(
                color: neutralBorder,
              ),
            ),
          ),
          child: SizedBox(
            height: 56,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _unggahTangkapan,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                "Unggah Hasil Tangkapan",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.015,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================== HELPER WIDGETS ==================

  Widget _buildHargaField(
      InputDecoration Function({
      String? hintText,
      Widget? prefix,
      Widget? suffix,
      })
      inputDecoration,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Harga",
          style: TextStyle(
            color: neutralDark,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _hargaController,
          keyboardType: TextInputType.number,
          decoration: inputDecoration(
            hintText: "50.000",
            prefix: const Text(
              "Rp",
              style: TextStyle(
                color: neutralDark,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "Harga akan ditampilkan per kilogram.",
          style: TextStyle(
            color: neutralText,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildStokField(
      InputDecoration Function({
      String? hintText,
      Widget? prefix,
      Widget? suffix,
      })
      inputDecoration,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Stok Tersedia",
          style: TextStyle(
            color: neutralDark,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _stokController,
          keyboardType: TextInputType.number,
          decoration: inputDecoration(
            hintText: "10",
            suffix: const Text(
              "kg",
              style: TextStyle(
                color: neutralDark,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
