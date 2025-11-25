import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../fisher/fisher_dashboard_screen.dart';
import '../consumer/consumer_marketplace_screen.dart';

const Color kPrimaryColor = Color(0xFF005A9C);
const Color kTextPrimary = Color(0xFF111618);
const Color kTextSecondary = Color(0xFF888888);
const Color kBorderColor = Color(0xFFDBE2E6);

enum UserRole { fisher, customer }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _obscurePassword = true;
  UserRole _selectedRole = UserRole.fisher; // default: Nelayan

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Pindah ke dashboard sesuai role
  void _goToDashboard() {
    Widget target;
    if (_selectedRole == UserRole.fisher) {
      target = const FisherDashboardScreen();
    } else {
      target = const ConsumerMarketplaceScreen();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => target),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                const SizedBox(height: 24),

                // LOGO
                Center(
                  child: Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.waves,
                            size: 40,
                            color: kPrimaryColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Jalaku",
                            style: textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: kTextPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // TAB (Masuk / Daftar)
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: kBorderColor),
                    ),
                  ),
                  child: const TabBar(
                    labelColor: kPrimaryColor,
                    unselectedLabelColor: kTextSecondary,
                    indicatorColor: kPrimaryColor,
                    indicatorWeight: 3,
                    labelStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    tabs: [
                      Tab(text: "Masuk"),
                      Tab(text: "Daftar"),
                    ],
                  ),
                ),

                // ISI TAB
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildLoginTab(textTheme),
                      _buildRegisterTab(textTheme),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ====== PILIH ROLE (NELAYAN / KONSUMEN) ======
  Widget _buildRoleSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Masuk sebagai",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: kTextPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: RadioListTile<UserRole>(
                value: UserRole.fisher,
                groupValue: _selectedRole,
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: const Text(
                  "Nelayan",
                  style: TextStyle(fontSize: 14),
                ),
                onChanged: (val) {
                  setState(() {
                    _selectedRole = val!;
                  });
                },
              ),
            ),
            Expanded(
              child: RadioListTile<UserRole>(
                value: UserRole.customer,
                groupValue: _selectedRole,
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: const Text(
                  "Konsumen",
                  style: TextStyle(fontSize: 14),
                ),
                onChanged: (val) {
                  setState(() {
                    _selectedRole = val!;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ===== TAB MASUK =====
  Widget _buildLoginTab(TextTheme textTheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),

          // Email
          Text(
            "Email",
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: "Masukkan email Anda",
              border: _inputBorder(),
              enabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(color: kPrimaryColor),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            ),
          ),
          const SizedBox(height: 16),

          // Password
          Text(
            "Kata Sandi",
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              hintText: "Masukkan kata sandi Anda",
              border: _inputBorder(),
              enabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(color: kPrimaryColor),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                // TODO: fitur lupa sandi
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              child: const Text(
                "Lupa Kata Sandi?",
                style: TextStyle(
                  fontSize: 13,
                  color: kPrimaryColor,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // PILIH PERAN
          _buildRoleSelector(),

          const SizedBox(height: 12),

          // TOMBOL MASUK
          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: _goToDashboard,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Masuk",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Divider "atau"
          Row(
            children: [
              Expanded(child: Divider(color: kBorderColor)),
              const SizedBox(width: 8),
              Text(
                "atau",
                style: textTheme.bodySmall?.copyWith(
                  color: kTextSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(child: Divider(color: kBorderColor)),
            ],
          ),

          const SizedBox(height: 20),

          // Google
          _SocialButton(
            label: "Lanjutkan dengan Google",
            icon: Image.network(
              "https://lh3.googleusercontent.com/COxitqgJr1sJnIDe8-jiKhxDx1FrYbtRHKJ9z_hELisAlapwE9LUPh6fcXIfb5vwpbMl4xl9H9TRFPc5NOO8Sb3VSgIBrfRYvW6cUA",
              height: 24,
              width: 24,
            ),
            onTap: () {
              // TODO: login Google
            },
          ),

          const SizedBox(height: 12),

          // Facebook
          _SocialButton(
            label: "Lanjutkan dengan Facebook",
            icon: const Icon(
              Icons.facebook,
              color: Color(0xFF1877F2),
            ),
            onTap: () {
              // TODO: login FB
            },
          ),

          const SizedBox(height: 24),

          // Footer
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: const [
                _FooterLink(text: "Syarat & Ketentuan"),
                Text(
                  "•",
                  style: TextStyle(color: kTextSecondary, fontSize: 12),
                ),
                _FooterLink(text: "Kebijakan Privasi"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== TAB DAFTAR (simple, untuk demo) =====
  Widget _buildRegisterTab(TextTheme textTheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          Text(
            "Daftar Akun",
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Untuk demo, setelah mengisi data dan menekan Daftar, kamu langsung masuk ke halaman sesuai peran.",
            style: textTheme.bodySmall?.copyWith(
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 24),

          Text(
            "Nama Lengkap",
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              hintText: "Masukkan nama Anda",
              border: _inputBorder(),
              enabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(color: kPrimaryColor),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            "Email",
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            decoration: InputDecoration(
              hintText: "Masukkan email Anda",
              border: _inputBorder(),
              enabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(color: kPrimaryColor),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            "Kata Sandi",
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            obscureText: true,
            decoration: InputDecoration(
              hintText: "Buat kata sandi",
              border: _inputBorder(),
              enabledBorder: _inputBorder(),
              focusedBorder: _inputBorder(color: kPrimaryColor),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            ),
          ),

          const SizedBox(height: 16),

          // Pilih peran untuk akun ini juga
          _buildRoleSelector(),

          const SizedBox(height: 16),

          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: _goToDashboard,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Daftar",
                style: TextStyle(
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

  // ===== helper border =====
  static OutlineInputBorder _inputBorder({Color color = kBorderColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: 1),
    );
  }
}

// ===== BUTTON SOSMED =====
class _SocialButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: kBorderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          backgroundColor: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  color: kTextPrimary,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== FOOTER LINK =====
class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        color: kTextSecondary,
        decoration: TextDecoration.underline,
      ),
    );
  }
}
