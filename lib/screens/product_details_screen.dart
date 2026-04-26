import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _currentImageIndex = 0;
  String _selectedSize = 'M';
  String _selectedColor = 'Desert Sand';

  final List<String> _images = [
    'https://lh3.googleusercontent.com/aida-public/AB6AXuDT4aCmLni8iT8ymbJUaSukcwsEvOlkwZQj_6xLCHRGagQPgMCcRe52ObPqxQi25bJL41ox8x0-nEtNo7EKaToUG0BstSHpiFW0b-Jhm0bwZNh_bGOJefNHAnmGA_q5anTTBByajDeOEyqU8SMlblCoTL_-t3zGA_Fw4D54h_zm7A___LVwmqjy1XvkqWGewCXOVBsaiJkkHWeaFZcKoerJd3ItCsVNDbJ-w4xpiGX8Wex0Spiojyj2xMkPtgsDQPkmIZDqI_Ov7VxE',
    'https://lh3.googleusercontent.com/aida-public/AB6AXuDFC_SKaD-JBvVjWEiBRglGS6W3Gncsvi3yNj6-78EnBTfMgy0SfEjYhkrKpgyq18FTQixwmjc9CE1C4P7Bzbioq95eMWmqfDXokzgJDF72UKMOfULAoApyZk0Bqxye8VaYlnnwxRv1WqwwcfSO2NJtq5rsBdUnNPkWdz7rBpzKTPX2RZ5okCucS6qua3PMsagSlrebfs3zLjNDHelJbYalHTJXOVErEsSl41IC6x9aDeW6Jig9u0DvhsN3M7Lt6oWzSzVFQ9youxCZ',
    'https://lh3.googleusercontent.com/aida-public/AB6AXuCo35xWYGW5pzZTtVrO_lWHPC-6qjTjzH8e6sAnssoH73DseEVzt8Bvch-UbXjGM6aIZU0PjEPu_FoqZ4MyEcRvun5l5jkYmEo_rV4R0GV7uIKslw-N2gxy1AjquDTZB02lEycVatbddGZszeUXfC8vbys6KdFPKBfkG-reN0tV1g4cQydO0PUhNAPKTT_QOGKiiBAYfk7MtV7ohBCGf7QzChw1DdTe8Zus9vwN3h9DTZqyPDad5OWm-rIzOgyHT7jOBYhB8mAueU1R',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageGallery(),
                _buildProductInfo(),
                _buildRecommendedSection(),
                const SizedBox(height: 120),
              ],
            ),
          ),
          _buildAppBar(context),
          _buildStickyBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => context.canPop() ? context.pop() : context.go('/'),
                child: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.arrow_back, color: Colors.black),
                ),
              ),
              Text(
                'Style Haven',
                style: GoogleFonts.epilogue(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
              const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.favorite_border, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageGallery() {
    return SizedBox(
      height: 530,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: _images.length,
            onPageChanged: (index) => setState(() => _currentImageIndex = index),
            itemBuilder: (context, index) {
              return Image.network(
                _images[index],
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _images.asMap().entries.map((entry) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentImageIndex == entry.key
                        ? Colors.white
                        : Colors.white.withOpacity(0.4),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfo() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  'Classic Trench Coat',
                  style: GoogleFonts.epilogue(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Text(
                r'$299.00',
                style: GoogleFonts.epilogue(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF45464D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'HERITAGE COLLECTION',
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF76777D),
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 32),
          _buildColorSelector(),
          const SizedBox(height: 32),
          _buildSizeSelector(),
          const SizedBox(height: 32),
          _buildExpandableSection('Description', 'A timeless essential reimagined for the modern wardrobe. This double-breasted trench coat is crafted from premium, water-repellent cotton gabardine. Featuring a signature storm shield, epaulettes, and a belted waist for a tailored silhouette.'),
          _buildExpandableSection('Composition & Care', 'Outer: 100% Cotton. Lining: 100% Viscose. Dry clean only. Made in Italy.'),
          _buildExpandableSection('Shipping & Returns', 'Complimentary standard shipping on all orders. Returns accepted within 14 days of delivery.'),
        ],
      ),
    );
  }

  Widget _buildColorSelector() {
    final colors = [
      {'name': 'Desert Sand', 'color': const Color(0xFFD2B48C)},
      {'name': 'Black', 'color': const Color(0xFF1C1C1C)},
      {'name': 'Navy', 'color': const Color(0xFF2F4F4F)},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.manrope(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
            children: [
              const TextSpan(text: 'COLOR: '),
              TextSpan(text: _selectedColor, style: const TextStyle(color: Color(0xFF76777D))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: colors.map((color) {
            final isSelected = _selectedColor == color['name'];
            return GestureDetector(
              onTap: () => setState(() => _selectedColor = color['name'] as String),
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? Colors.black : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: color['color'] as Color,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    final sizes = ['S', 'M', 'L', 'XL'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'SELECT SIZE',
              style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Text(
              'SIZE GUIDE',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF76777D),
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: sizes.map((size) {
            final isSelected = _selectedSize == size;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedSize = size),
                child: Container(
                  height: 56,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? Colors.black : const Color(0xFFC6C6CD),
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      size,
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildExpandableSection(String title, String content) {
    return ExpansionTile(
      title: Text(
        title.toUpperCase(),
        style: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
        ),
      ),
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: 16),
      expandedAlignment: Alignment.topLeft,
      shape: const Border(),
      children: [
        Text(
          content,
          style: GoogleFonts.manrope(
            fontSize: 16,
            height: 1.5,
            color: const Color(0xFF45464D),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Complete the Look',
            style: GoogleFonts.epilogue(fontSize: 28, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildSmallProductCard('Leather Boots', r'$185.00', 'https://lh3.googleusercontent.com/aida-public/AB6AXuD-kQQ106fmoSAue1zc1inv03H7Ddk17fihJZdua1gsGgFV5e7t5_apzqe1ANoEeUwQXFcCJzXIW37S1gSr-CPFdzkxa7FVC3MCxDjvtz_s-wtLjEaU3olKlVM2Z0BtUPHFSia0Qj54-rDrqcrM64tQaB_iR_mMhbpHYR6nLhblIfRoyPKKY29qQjL02kCo2oGZEJX8x3BaFDRl7WsRe3XJH6E09RezTfS4gea0s_mrlv3jkRCN_2yQuiJNGfaOJNWbS30lLBnqQ_V1')),
              const SizedBox(width: 16),
              Expanded(child: _buildSmallProductCard('Structured Bag', r'$420.00', 'https://lh3.googleusercontent.com/aida-public/AB6AXuAYA0_nhTlU6FQH72sj0RX2CcuW32leDL3nGt-FxAcCSfba7kyeZ9S8fU6twCyr9Cw6hUlA8Hlo_DBSnYCi3wUWELG4OuKzalf8FKf8EBgx6qFB5hheWEOixFpxYT-7EGbGnJnsl-J3Qu3kyHig6KLrMXvprgxo3dfMgDGxSiHmPt3W3Gtfglm91cgdXRMmIVDeTuB1PMbwgHG4_I4kiQ6ucr0gc6nRTPgvdK7PbhJlKrsyGz6eYCGAFI4cxZ6g5wb9ioUJJ6NeJNEN')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSmallProductCard(String title, String price, String imageUrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 3 / 4,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(title, style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600)),
        Text(price, style: GoogleFonts.manrope(fontSize: 12, color: const Color(0xFF76777D))),
      ],
    );
  }

  Widget _buildStickyBottomBar(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.7),
        ),
        child: ClipRRect(
          child: Row(
            children: [
              Container(
                width: 64,
                height: 56,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFC6C6CD)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.share, color: Color(0xFF45464D)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<CartProvider>().addItem(
                      'trench-coat-1',
                      'Classic Trench Coat',
                      'Desert Sand, Size $_selectedSize',
                      299.00,
                      _images[0],
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to cart!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    elevation: 10,
                    shadowColor: Colors.black.withOpacity(0.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_bag, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'ADD TO CART',
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
