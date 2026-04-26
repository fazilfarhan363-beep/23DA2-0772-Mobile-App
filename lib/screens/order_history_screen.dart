import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order History',
                    style: GoogleFonts.epilogue(fontSize: 36, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Review and track your curated luxury purchases.',
                    style: GoogleFonts.manrope(fontSize: 16, color: const Color(0xFF5C5F61)),
                  ),
                  const SizedBox(height: 32),
                  _buildFilterChips(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildOrderCard(
                  '#LX-99281',
                  'In Transit',
                  'Oct 24, 2023',
                  1240.00,
                  3,
                  [
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuAkN0sQ4vuizXE7bpapdjdYFdajzCgNy4G6FcHnRe7EVCEnn4SymCaTufA_wxgu-ZMGXbziayVKPEZEZoNN0KEgJW2XMXW-3oor-KuIGUJK5i2-NMWfU3jwBtvbVqu8ZjbxfV83hZ2VOUZS65JSspJLHB9cM4ApEinENZJ990hI9b-oNuua_TuWkhA52d5M4ln_Ps6KKJcDrqFuFvXTXUPoy3B-WQzt2hmkKxKOpzshsla4TEas94lTxqPPoWXyqzqJli8hIx2i3vF0',
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuCzjji4Zq4ra1YConIWdqgacDmv9NZiYgdvXtwXgXRDS0PylqVDP5e84TvI7X_t6y5qz3_fQO5fZ97raL3Camn5-cNbOT-7l5drCmP3heRczNnDSiQsDaYwL_S7aV1LhaZ0ny873EPbKsR35I7IhAmjUTRdbgR7N8eDU6jfEHTXtCufGpuS8kW7Ns-TO0vUDbasyk9QJ_Y7Xcgxc8uLVkFldTTqmIxdYK1Su4_Dtjyq3HWhVL8bNT9wCsg4GP997MSC9w5c-YMeIDHL',
                  ],
                  statusText: 'Departed Sorting Center',
                ),
                const SizedBox(height: 24),
                _buildOrderCard(
                  '#LX-99150',
                  'Delivered',
                  'Oct 18, 2023',
                  450.00,
                  1,
                  ['https://lh3.googleusercontent.com/aida-public/AB6AXuBqlQ79PONvbvQht79VboW4hM3HeorRWV0ImzrlV8sHwS12vfe8AfFm6XD4-RVv7BuNMeCBu5PE7AwXsHICNdY5d8P9F3Vqh533xIx2Tqc_W3cy9MuIw7h9r7De1cA77OojPc2R8TSP6ApIXKZyJTRUgMG8U7riDsXccLbxrnxn71d9r7iPLHFxAGq6EpLQsjzypsV9bKF4SImvOe3FFS6LyMUeMJ8sI0SO27Cf2DkmdS5rauVCoaXL01caoI8RxVo_9AY_T1Cl3HcM'],
                  showReorder: true,
                ),
                const SizedBox(height: 48),
                _buildHelpSection(),
                const SizedBox(height: 120),
              ]),
            ),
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
      title: Text(
        'Style Haven',
        style: GoogleFonts.epilogue(
          fontSize: 24,
          fontWeight: FontWeight.w900,
          letterSpacing: -1,
          color: Colors.black,
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All Orders', 'In Transit', 'Delivered', 'Cancelled'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final isSelected = filter == 'All Orders';
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (_) {},
              backgroundColor: const Color(0xFFF0EDEF),
              selectedColor: Colors.black,
              labelStyle: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.black,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOrderCard(
    String id,
    String status,
    String date,
    double total,
    int itemCount,
    List<String> images, {
    String? statusText,
    bool showReorder = false,
  }) {
    final statusColor = status == 'In Transit' ? const Color(0xFFE0E3E5) : const Color(0xFFDDE3EB);
    final statusTextColor = status == 'In Transit' ? const Color(0xFF191C1E) : const Color(0xFF161C22);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: GoogleFonts.manrope(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        color: statusTextColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    id,
                    style: GoogleFonts.epilogue(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    status == 'In Transit' ? 'Expected: $date' : date,
                    style: GoogleFonts.manrope(fontSize: 12, color: const Color(0xFF76777D)),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: GoogleFonts.epilogue(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '$itemCount Items',
                    style: GoogleFonts.manrope(fontSize: 12, color: const Color(0xFF76777D)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              ...images.map((img) => Container(
                    width: 64,
                    height: 64,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
                    ),
                  )),
              if (itemCount > images.length)
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0EDEF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      '+${itemCount - images.length}',
                      style: GoogleFonts.manrope(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFE4E2E4)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (statusText != null)
                Row(
                  children: [
                    const Icon(Icons.local_shipping_outlined, size: 16, color: Color(0xFF5C5F61)),
                    const SizedBox(width: 8),
                    Text(
                      statusText,
                      style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF5C5F61)),
                    ),
                  ],
                )
              else if (showReorder)
                Text(
                  'Reorder',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                )
              else
                const SizedBox(),
              const Icon(Icons.chevron_right, color: Color(0xFF76777D)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHelpSection() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF131B2E),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Need help?',
                    style: GoogleFonts.epilogue(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                  Text(
                    'Our concierge is here for you.',
                    style: GoogleFonts.manrope(fontSize: 16, color: const Color(0xFFBEC6E0)),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                ),
                child: const Text('Contact'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildInfoCard(Icons.refresh, 'Easy Returns', '30-day policy')),
            const SizedBox(width: 16),
            Expanded(child: _buildInfoCard(Icons.verified_user_outlined, 'Warranty', 'Premium care')),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF0EDEF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.black),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            subtitle,
            style: GoogleFonts.manrope(fontSize: 12, color: const Color(0xFF5C5F61)),
          ),
        ],
      ),
    );
  }
}
