import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SafetyAlertScreen extends StatefulWidget {
  const SafetyAlertScreen({super.key});

  @override
  State<SafetyAlertScreen> createState() => _SafetyAlertScreenState();
}

class _SafetyAlertScreenState extends State<SafetyAlertScreen> {
  bool _isSosPressed = false;

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF0DA6F2);
    const Color backgroundLight = Color(0xFFF5F7F8);
    const Color backgroundDark = Color(0xFF101C22);
    const Color dangerColor = Color(0xFFE74C3C);

    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: backgroundLight,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.black87,
              size: 24,
            ),
          ),
          centerTitle: true,
          title: const Text(
            "Keselamatan & Peringatan",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.015,
              color: Colors.black87,
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Weather alert card
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: dangerColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: dangerColor.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.thunderstorm,
                        size: 32,
                        color: dangerColor,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Danger",
                              style: textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                                color: dangerColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "PERINGATAN CUACA BURUK",
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.015,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Potensi gelombang tinggi & angin kencang.",
                              style: textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF4B5563),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "Sumber: BMKG",
                              style: textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // SOS section (isi tengah)
              Expanded(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    // Panic button
                    Center(
                      child: GestureDetector(
                        onLongPressStart: (_) {
                          setState(() => _isSosPressed = true);
                          // TODO: mulai kirim sinyal darurat / timer
                        },
                        onLongPressEnd: (_) {
                          setState(() => _isSosPressed = false);
                          // TODO: konfirmasi kirim SOS
                        },
                        child: AnimatedScale(
                          scale: _isSosPressed ? 0.95 : 1.0,
                          duration: const Duration(milliseconds: 100),
                          child: Container(
                            width: 192,
                            height: 192,
                            decoration: BoxDecoration(
                              color: dangerColor,
                              shape: BoxShape.circle,
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x55000000),
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Container(
                                width: 172,
                                height: 172,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withOpacity(
                                      _isSosPressed ? 1 : 0.5,
                                    ),
                                    width: 4,
                                  ),
                                ),
                                child: const Center(
                                  child: Text(
                                    "SOS",
                                    style: TextStyle(
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        "Tekan dan tahan untuk mengirim sinyal darurat.",
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Emergency info bottom section
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  children: [
                    Text(
                      "Lokasi terakhir Anda akan dikirim ke kontak darurat:",
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFE5E7EB),
                        ),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.account_circle,
                                size: 20,
                                color: primaryColor,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Istri - 081234567890",
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF374151),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 1,
                            color: const Color(0xFFE5E7EB),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.location_on,
                                size: 20,
                                color: primaryColor,
                              ),
                              const SizedBox(width: 6),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "-6.1754° S, 106.8272° E",
                                    style: textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF374151),
                                    ),
                                  ),
                                  Text(
                                    "Diperbarui 5 menit lalu",
                                    style: textTheme.bodySmall?.copyWith(
                                      color: const Color(0xFF6B7280),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
