import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/product_card.dart';
import '../theme/app_theme.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String _selectedCategory = 'All Items';

  final List<Map<String, dynamic>> _products = [
    // WOMEN
    {
      'title': 'Red Silk Evening Gown',
      'brand': 'Aura Atelier',
      'price': r'$450.00',
      'imageUrl': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?q=80&w=1000&auto=format&fit=crop',
      'category': 'Dresses',
    },
    {
      'title': 'Floral Summer Dress',
      'brand': 'Aesthetique',
      'price': r'$285.00',
      'imageUrl': 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?q=80&w=1000&auto=format&fit=crop',
      'category': 'Dresses',
      'isNew': true,
    },
    {
      'title': 'Black Cocktail Dress',
      'brand': 'Vogue Collection',
      'price': r'$320.00',
      'imageUrl': 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?q=80&w=1000&auto=format&fit=crop',
      'category': 'Dresses',
    },
    {
      'title': 'White Lace Day Dress',
      'brand': 'Moderne',
      'price': r'$210.00',
      'imageUrl': 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?q=80&w=1000&auto=format&fit=crop',
      'category': 'Dresses',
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
    // NEW IN (Mix)
    {
      'title': 'Classic Charcoal Suit',
      'brand': 'Moderne',
      'price': r'$540.00',
      'imageUrl': 'https://images.unsplash.com/photo-1593032465175-481ac7f401a0?q=80&w=1000&auto=format&fit=crop',
      'category': 'New In',
    },
    {
      'title': 'Navy Slim Fit Suit',
      'brand': 'Lumière',
      'price': r'$450.00',
      'imageUrl': 'https://images.unsplash.com/photo-1598808503744-3ede71556277?q=80&w=1000&auto=format&fit=crop',
      'category': 'New In',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Column(
                    children: [
                      _buildSearchBar(),
                      const SizedBox(height: 16),
                      _buildFilterBar(),
                    ],
                  ),
                ),
              ),
              _buildProductGrid(context),
              const SliverToBoxAdapter(
                child: SizedBox(height: 120),
              ),
            ],
          ),
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomNavBar(currentIndex: 1),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.white.withOpacity(0.8),
      floating: true,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(
          context.canPop() ? Icons.arrow_back : Icons.menu,
          color: Colors.black,
        ),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            // Open drawer or other action
          }
        },
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Style Haven',
            style: GoogleFonts.epilogue(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: -1,
              color: Colors.black,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.black),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F5),
        borderRadius: BorderRadius.circular(999),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFF76777D)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search curated collection...',
                hintStyle: GoogleFonts.manrope(
                  color: const Color(0xFF76777D),
                  fontSize: 16,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    final categories = ['All Items', 'New In', 'Dresses', 'Accessories'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((category) {
                final isSelected = _selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.black : const Color(0xFFE4E2E4),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        category,
                        style: GoogleFonts.manrope(
                          color: isSelected ? Colors.white : const Color(0xFF45464D),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Row(
          children: [
            const Icon(Icons.tune, size: 20),
            const SizedBox(width: 4),
            Text(
              'FILTERS',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProductGrid(BuildContext context) {
    final filteredProducts = _selectedCategory == 'All Items'
        ? _products
        : _products.where((p) => p['category'] == _selectedCategory).toList();

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 24,
          crossAxisSpacing: 16,
          childAspectRatio: 0.55,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final product = filteredProducts[index];
            return ProductCard(
              title: product['title'] as String,
              brand: product['brand'] as String,
              price: product['price'] as String,
              imageUrl: product['imageUrl'] as String,
              isNew: product['isNew'] == true,
              oldPrice: product['oldPrice'] as String?,
              onTap: () => context.push('/product-details'),
            );
          },
          childCount: filteredProducts.length,
        ),
      ),
    );
  }
}
