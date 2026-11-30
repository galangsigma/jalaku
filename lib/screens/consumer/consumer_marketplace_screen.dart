import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'consumer_product_detail_screen.dart';
import 'consumer_orders_screen.dart';
import 'consumer_profile_screen.dart';

class ConsumerMarketplaceScreen extends StatefulWidget {
  const ConsumerMarketplaceScreen({super.key});

  @override
  State<ConsumerMarketplaceScreen> createState() =>
      _ConsumerMarketplaceScreenState();
}

class _ConsumerMarketplaceScreenState
    extends State<ConsumerMarketplaceScreen> {
  int _bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF0DA6F2);
    const Color backgroundLight = Color(0xFFF5F7F8);
    const Color textPrimary = Color(0xFF111618);

    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    final products = [
      {
        "sellerName": "Nelayan Budi",
        "sellerLocation": "Pelabuhan Muara Angke",
        "avatarUrl":
        "https://lh3.googleusercontent.com/aida-public/AB6AXuAJZfEfDViYQcBV7-KJwk86a9qH4K8HrcbEgoDWGjlO9skNo60G6TeaBGpK-dPltE0M4miB3qre4Myv5GIzWzVhEgDOPYdihBSDYW3ImPbktj4KcpP2FC5fXJaFrzQoMILD4qbRwvRW1G2yzm611k9OPrUCH1Ix6skKGB7pVTj4QKEZiMVZ0QvE0Kd-cUjdtI_-1l6ANxouVYx3liASvwEBdWA4VucWdCURpCCCnF1yRuNjmCQ5vRDoaeOQ0c-WKHwGTAVR9HaEShuc",
        "imageUrl":
        "https://lh3.googleusercontent.com/aida-public/AB6AXuCi6UZZ2ZfhSIbpb2gcDfZMdMJhTLq53L8lvV78wYlOUuzx0Ay5LitECWhKcJ7d7TDvN1T3qRd85XLMz7c3Rp6SvYrhq4ElKgR3ZDsMcyY-3tZz1AWTOmmlUDgSQfTnFqZ9mVekYwRGYexyZLwume2tJOdwOp0oReg64QxoKu27PVqxpdH3zvkcBrxTf8m5NwBLaHNnbVPxsNj6JBqIsoRKSOsIBm511p5UWKR8EGkp90OlfKZSnIJwlC-_37n9kaxL9fIGqyv7nbmw",
        "productName": "Ikan Tuna Sirip Biru Segar",
        "price": "Rp 150.000 / kg",
      },
      {
        "sellerName": "Kapal Jaya",
        "sellerLocation": "Dermaga Sunda Kelapa",
        "avatarUrl":
        "https://lh3.googleusercontent.com/aida-public/AB6AXuC6LMo1aI0fMLN9N5hTnXyLzaSgstrNjPS0Az7gi1yvVYqwACMxigty97L_sb-LflMgq-yG4zWGfNsU3goJe_Ni7RClA4KuHd_fyFzqoo-MHuDfNSev-yPLYIqGNt_jgjyAr4E2KhcgBJhyDndTZfcLxj2G-OwAgmyFdOrh4aw2Hw1342_zDenQtA79f5rWwhHbaSA2cCrd1cOC8yjL5TIt1YHvYKZn4rSsd1KsYuyzXzuFlndrbITqEc_AI9VmsGll5yoDaaMx13P5",
        "imageUrl":
        "https://lh3.googleusercontent.com/aida-public/AB6AXuD1CB3xIbZXykgk392H0inqYVL9YO4j8P7ucjFbl-YLMnfJOzhqt1lDo8F18RIfm4LYUp6ExvnUyyYQh72EaJN0M1a3ujcDWQbitr4CwZ6UAsLzXSi4GjOre4ad4peWu-PrCbIro5vfbMJmPJwd8MLR_9wFKzR_MBGXqLCIHxFvW00_UgMYGE6Onk1Zj407E3iA6ICfkCmVRWmUC2UP58q4JbpVOs1dhhBt7k7LQw8iLrOzHerIJepk8lzKJaauTMqotYs8go5emsvl",
        "productName": "Cumi-cumi Segar",
        "price": "Rp 80.000 / kg",
      },
    ];

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: backgroundLight,
        body: SafeArea(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 480),
              color: Colors.white,
              child: Column(
                children: [
                  // Top App Bar
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "https://lh3.googleusercontent.com/aida-public/AB6AXuBGXZVeGQqizFDoBreARGOnI8NYIvpwcIqkW2nG9dEX9a0u4fwqrs3TQtaHR2hiG2q40nroo-3Axw5-LipUernVoVtk2PuXpV_C3o7QzUSQOaveoMxgggVk8epe9je9O2DkYmWi3yER9AqtuL87hdJP_e2GfrglzmvQR1_N5YaTTp4mFn10OJ9upfL1ZZx_GU0ILiNfWDkYEbRXGLl9KrVGDub-eIbYa9MwPjoDI_OczRa2gIj2hlTiQuO5N9Nad0dJLV5ktvupodL1",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Jalaku",
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: textPrimary,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            _circleIconButton(
                              icon: Icons.search,
                              onTap: () {
                                // TODO: fitur search
                              },
                            ),
                            _circleIconButton(
                              icon: Icons.notifications,
                              onTap: () {
                                // TODO: notifikasi
                              },
                            ),
                            _circleIconButton(
                              icon: Icons.shopping_cart,
                              onTap: () {
                                // TODO: ke halaman keranjang
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                  // Headline
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        "Temukan Ikan Segar Hari Ini",
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                    ),
                  ),

                  // Filter chips
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _filterChip(
                            icon: Icons.swap_vert,
                            label: "Urutkan",
                            onTap: () {
                              // TODO: sort
                            },
                          ),
                          const SizedBox(width: 8),
                          _filterChip(
                            icon: Icons.category,
                            label: "Kategori Ikan",
                            onTap: () {},
                            isPrimary: true,
                            trailingIcon: Icons.arrow_drop_down,
                            primaryColor: primaryColor,
                          ),
                          const SizedBox(width: 8),
                          _filterChip(
                            icon: Icons.near_me,
                            label: "Lokasi Terdekat",
                            onTap: () {},
                          ),
                          const SizedBox(width: 8),
                          _filterChip(
                            icon: Icons.payments,
                            label: "Harga",
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Product feed
                  Expanded(
                    child: Container(
                      color: backgroundLight,
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final p = products[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _ProductCard(
                              sellerName: p["sellerName"] as String,
                              sellerLocation:
                              p["sellerLocation"] as String,
                              avatarUrl: p["avatarUrl"] as String,
                              imageUrl: p["imageUrl"] as String,
                              productName: p["productName"] as String,
                              price: p["price"] as String,
                              primaryColor: primaryColor,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ConsumerProductDetailScreen(
                                          productName:
                                          p["productName"] as String,
                                          price: p["price"] as String,
                                          imageUrl: p["imageUrl"] as String,
                                          sellerName:
                                          p["sellerName"] as String,
                                          sellerLocation:
                                          p["sellerLocation"] as String,
                                        ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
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
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _BottomNavItem(
                    index: 0,
                    currentIndex: _bottomIndex,
                    icon: Icons.home,
                    label: "Beranda",
                    primaryColor: primaryColor,
                    isBold: true,
                    filled: true,
                    onTap: () {
                      setState(() => _bottomIndex = 0);
                      // sudah di halaman ini
                    },
                  ),
                  _BottomNavItem(
                    index: 1,
                    currentIndex: _bottomIndex,
                    icon: Icons.receipt_long,
                    label: "Pesanan",
                    primaryColor: primaryColor,
                    onTap: () {
                      setState(() => _bottomIndex = 1);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ConsumerOrdersScreen(),
                        ),
                      );
                    },
                  ),
                  _BottomNavItem(
                    index: 2,
                    currentIndex: _bottomIndex,
                    icon: Icons.chat_bubble,
                    label: "Pesan",
                    primaryColor: primaryColor,
                    onTap: () {
                      setState(() => _bottomIndex = 2);
                      // TODO: nanti ke halaman pesan
                    },
                  ),
                  _BottomNavItem(
                    index: 3,
                    currentIndex: _bottomIndex,
                    icon: Icons.person,
                    label: "Profil",
                    primaryColor: primaryColor,
                    onTap: () {
                      setState(() => _bottomIndex = 3);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ConsumerProfileScreen(),
                        ),
                      );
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

  Widget _circleIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.only(left: 4),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 24, color: Colors.black87),
      ),
    );
  }

  Widget _filterChip({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isPrimary = false,
    IconData? trailingIcon,
    Color primaryColor = const Color(0xFF0DA6F2),
  }) {
    final bgColor = isPrimary
        ? primaryColor.withOpacity(0.2)
        : const Color(0xFFF5F7F8);
    final textColor = isPrimary ? primaryColor : Colors.black87;

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: textColor),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: 2),
              Icon(trailingIcon, size: 18, color: textColor),
            ]
          ],
        ),
      ),
    );
  }
}

// ------- PRODUCT CARD -------

class _ProductCard extends StatefulWidget {
  final String sellerName;
  final String sellerLocation;
  final String avatarUrl;
  final String imageUrl;
  final String productName;
  final String price;
  final Color primaryColor;
  final VoidCallback onTap;

  const _ProductCard({
    required this.sellerName,
    required this.sellerLocation,
    required this.avatarUrl,
    required this.imageUrl,
    required this.productName,
    required this.price,
    required this.primaryColor,
    required this.onTap,
  });

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.workSansTextTheme(
      Theme.of(context).textTheme,
    );

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x11000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // seller row
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: NetworkImage(widget.avatarUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.sellerName,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF111618),
                          ),
                        ),
                        Text(
                          widget.sellerLocation,
                          style: textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF607C8A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: more actions
                    },
                    icon: const Icon(
                      Icons.more_horiz,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            // image
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                widget.imageUrl,
                fit: BoxFit.cover,
              ),
            ),

            // info & actions
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.productName,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF111618),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                        },
                        icon: Icon(
                          _isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: _isFavorite ? Colors.red : Colors.grey,
                          size: 26,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.price,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: widget.primaryColor,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 40,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: tambah ke keranjang
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: widget.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: const Icon(
                            Icons.add_shopping_cart,
                            size: 18,
                          ),
                          label: const Text(
                            "Keranjang",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ------- BOTTOM NAV ITEM -------

class _BottomNavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData icon;
  final String label;
  final Color primaryColor;
  final bool isBold;
  final bool filled;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.label,
    required this.primaryColor,
    this.isBold = false,
    this.filled = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == currentIndex;
    final Color activeColor = primaryColor;
    final Color inactiveColor = Colors.grey.shade500;

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 24,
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
    );
  }
}
