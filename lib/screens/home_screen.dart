import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../widgets/bottom_nav_bar.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';

  final List<Map<String, dynamic>> _allProducts = [
    // WOMEN
    {
      'title': 'Red Silk Evening Gown',
      'brand': 'Aura Atelier',
      'price': r'$450.00',
      'imageUrl': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?q=80&w=1000&auto=format&fit=crop',
      'category': 'Women',
    },
    {
      'title': 'Floral Summer Dress',
      'brand': 'Aesthetique',
      'price': r'$285.00',
      'imageUrl': 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?q=80&w=1000&auto=format&fit=crop',
      'category': 'Women',
    },
    {
      'title': 'Black Cocktail Dress',
      'brand': 'Vogue Collection',
      'price': r'$320.00',
      'imageUrl': 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?q=80&w=1000&auto=format&fit=crop',
      'category': 'Women',
    },
    {
      'title': 'White Lace Day Dress',
      'brand': 'Moderne',
      'price': r'$210.00',
      'imageUrl': 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?q=80&w=1000&auto=format&fit=crop',
      'category': 'Women',
    },
    // MEN
    {
      'title': 'Classic Charcoal Suit',
      'brand': 'Moderne',
      'price': r'$540.00',
      'imageUrl': 'https://images.unsplash.com/photo-1593032465175-481ac7f401a0?q=80&w=1000&auto=format&fit=crop',
      'category': 'Men',
    },
    {
      'title': 'Classic White Linen Shirt',
      'brand': 'Estructura',
      'price': r'$85.00',
      'imageUrl': 'https://images.unsplash.com/photo-1598033129183-c4f50c7176c8?q=80&w=1000&auto=format&fit=crop',
      'category': 'Men',
    },
    {
      'title': 'Premium Denim Shirt',
      'brand': 'Urbanite',
      'price': r'$110.00',
      'imageUrl': 'https://images.unsplash.com/photo-1588359410705-1215b8273044?q=80&w=1000&auto=format&fit=crop',
      'category': 'Men',
    },
    {
      'title': 'Navy Slim Fit Suit',
      'brand': 'Lumière',
      'price': r'$450.00',
      'imageUrl': 'https://images.unsplash.com/photo-1598808503744-3ede71556277?q=80&w=1000&auto=format&fit=crop',
      'category': 'Men',
    },
    {
      'title': 'Modern Business Suit',
      'brand': 'Estructura',
      'price': r'$520.00',
      'imageUrl': 'https://images.unsplash.com/photo-1617137968427-85924c800a22?q=80&w=1000&auto=format&fit=crop',
      'category': 'Men',
    },
    // KIDS
    {
      'title': 'Pink Princess Dress',
      'brand': 'Urbanite',
      'price': r'$180.00',
      'imageUrl': 'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?q=80&w=1000&auto=format&fit=crop',
      'category': 'Kids',
    },
    {
      'title': 'Denim Overall Set',
      'brand': 'Earth First',
      'price': r'$75.00',
      'imageUrl': 'https://images.unsplash.com/photo-1519457431-7573954588df?q=80&w=1000&auto=format&fit=crop',
      'category': 'Kids',
    },
    {
      'title': 'Floral Summer Outfit',
      'brand': 'Nordic Kids',
      'price': r'$65.00',
      'imageUrl': 'https://images.unsplash.com/photo-1503919005314-30d93d07d823?q=80&w=1000&auto=format&fit=crop',
      'category': 'Kids',
    },
    {
      'title': 'Casual Cool Set',
      'brand': 'Active Kids',
      'price': r'$55.00',
      'imageUrl': 'https://images.unsplash.com/photo-1471286174890-9c112ffca5b4?q=80&w=1000&auto=format&fit=crop',
      'category': 'Kids',
    },
    // ACCESSORIES
    {
      'title': 'Petite Leather Tote',
      'brand': 'Maison Luxe',
      'price': r'$890.00',
      'imageUrl': 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?q=80&w=1000&auto=format&fit=crop',
      'category': 'Accessories',
      'isNew': true,
    },
    {
      'title': 'Velvet Evening Bag',
      'brand': 'Lumière',
      'price': r'$320.00',
      'imageUrl': 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?q=80&w=1000&auto=format&fit=crop',
      'category': 'Accessories',
    },
    {
      'title': 'Silk Scarf',
      'brand': 'Oracle',
      'price': r'$185.00',
      'imageUrl': 'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?q=80&w=1000&auto=format&fit=crop',
      'category': 'Accessories',
    },
    {
      'title': 'Gold Link Bracelet',
      'brand': 'Oracle',
      'price': r'$980.00',
      'imageUrl': 'https://images.unsplash.com/photo-1611085583191-a3b1a308c021?q=80&w=1000&auto=format&fit=crop',
      'category': 'Accessories',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 80,
              bottom: 120,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroSection(context),
                const SizedBox(height: 32),
                _buildCategoriesSection(),
                const SizedBox(height: 32),
                _buildFeaturedSection(context),
                const SizedBox(height: 32),
                _buildPromiseSection(),
              ],
            ),
          ),
          _buildAppBar(context),
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomNavBar(currentIndex: 0),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () {},
            ),
            Text(
              'Style Haven',
              style: GoogleFonts.epilogue(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
            const Row(
              children: [
                Icon(Icons.search, color: Colors.black),
                SizedBox(width: 16),
                Icon(Icons.favorite_border, color: Colors.black),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 450,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          image: const DecorationImage(
            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuDCNc0T7xgprkLAyoobXbdmmjnDnGGvkmjDrhWIrk2HRKR2NK7Da3qyL8ZHea63NQpR6brN28K7tBoPql6sltlqCPW9yob9rq3RC5flTRx9_86PUOI-kOJMpVWkWu5GY8sSbeBk29zlfpSvpYurDHWlL8NKj5rgNvAayrE5x-J76_VsU7c5C3Dy1-Qt2tKOXnj2laaeIgjecJ_XEyLDl5YcMCSDD8mzpINMGHJqQvREcr_SffZ1Pdy25iJPccODa-9YHK-j9q8emfRX'),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withOpacity(0.6),
                Colors.transparent,
              ],
            ),
          ),
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NEW SEASON',
                style: GoogleFonts.manrope(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Discover Your Style',
                style: GoogleFonts.epilogue(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/shop'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                child: const Text('SHOP THE COLLECTION'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    final categories = ['All', 'Women', 'Men', 'Kids', 'Accessories'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: categories.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : const Color(0xFFE4E2E4),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  category,
                  style: GoogleFonts.manrope(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFeaturedSection(BuildContext context) {
    final filteredProducts = _selectedCategory == 'All'
        ? _allProducts
        : _allProducts.where((p) => p['category'] == _selectedCategory).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Featured',
                    style: GoogleFonts.epilogue(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Selected by our curators',
                    style: GoogleFonts.manrope(
                      color: const Color(0xFF45464D),
                    ),
                  ),
                ],
              ),
              const Text(
                'View All',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          if (filteredProducts.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  'No items found for this category.',
                  style: GoogleFonts.manrope(color: Colors.grey),
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 24,
                crossAxisSpacing: 16,
                childAspectRatio: 0.55,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return _buildProductCard(
                  context,
                  product['title'],
                  product['brand'],
                  product['price'],
                  product['imageUrl'],
                  isNew: product['isNew'] ?? false,
                );
              },
            ),
          const SizedBox(height: 16),
          if (_selectedCategory == 'All' || _selectedCategory == 'Women')
            _buildLargeProductCard(
              context,
              'Sculptural Silk Midi',
              'Vogue Collection',
              r'$1,200.00',
              'https://images.unsplash.com/photo-1490481658045-342d897f019b?q=80&w=1000&auto=format&fit=crop',
            ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, String title, String brand, String price, String imageUrl, {bool isNew = false}) {
    return GestureDetector(
      onTap: () => context.push('/product-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 3 / 4,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  if (isNew)
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'NEW',
                          style: GoogleFonts.manrope(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  const Positioned(
                    top: 16,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white70,
                      radius: 18,
                      child: Icon(Icons.favorite_border, size: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            brand.toUpperCase(),
            style: GoogleFonts.manrope(
              fontSize: 12,
              color: const Color(0xFF45464D),
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
          Text(
            title,
            style: GoogleFonts.epilogue(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            price,
            style: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLargeProductCard(BuildContext context, String title, String brand, String price, String imageUrl) {
    return GestureDetector(
      onTap: () => context.push('/product-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Stack(
                children: [
                  Positioned(
                    top: 16,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white70,
                      radius: 18,
                      child: Icon(Icons.favorite_border, size: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    brand.toUpperCase(),
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      color: const Color(0xFF45464D),
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    title,
                    style: GoogleFonts.epilogue(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                price,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPromiseSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: const Color(0xFF131B2E),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Column(
          children: [
            const Icon(Icons.verified, color: Colors.white, size: 32),
            const SizedBox(height: 16),
            Text(
              'The Style Haven Promise',
              style: GoogleFonts.epilogue(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Every piece is hand-selected and authenticated by our world-class stylists to ensure the highest standards of luxury and quality.',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                color: const Color(0xFF7C839B),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
