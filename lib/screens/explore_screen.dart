import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/settings_manager.dart';
import '../models/hotel_model.dart';
import '../models/food_model.dart';
import '../models/place_model.dart';
import 'details_screen.dart';
import 'food_details_screen.dart';
import 'plan_grid_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  // State variables
  String selectedCategory = "Plan";
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // --- DATA ---
  final List<Map<String, dynamic>> _allData = [
    // --- PLANS ---
    {
      "category": "Plan",
      "name": "3 Days in Angkor",
      "rating": "5.0",
      "reviews": "1k+",
      "description": "Complete guide to the temples including sunrise.",
      "price": "150",
      "discount": "Save 20%",
      "image": "lib/assets/travel2.jpeg",
    },
    {
      "category": "Plan",
      "name": "Kulen Mountain Trip",
      "rating": "4.8",
      "reviews": "850",
      "description": "Swim in the holy waterfall and visit the giant Buddha.",
      "price": "80",
      "discount": "10% OFF",
      "image": "lib/assets/travel22.jpeg",
    },
    {
      "category": "Plan",
      "name": "Floating Village",
      "rating": "4.5",
      "reviews": "500",
      "description": "Explore life on the water at Kompong Phluk.",
      "price": "45",
      "discount": "",
      "image": "lib/assets/travel21.jpeg",
    },
    // *** UPDATED: PUB STREET IS $0 ***
    {
      "category": "Plan",
      "name": "Pub Street",
      "rating": "4.9",
      "reviews": "2.5k",
      "description": "The heart of nightlife in Siem Reap. Lively and fun.",
      "price": "0", // Matches Home Screen ($0)
      "discount": "Free Entry",
      "image": "lib/assets/travel20.jpeg",
    },
    {
      "category": "Plan",
      "name": "Angkor Bike Tour",
      "rating": "4.7",
      "reviews": "300",
      "description": "Cycling through the jungle trails of Angkor Park.",
      "price": "25",
      "discount": "Best Value",
      "image": "lib/assets/travel8.jpeg",
    },

    // --- HOTELS ---
    {
      "category": "Hotel",
      "name": "Tanei Angkor Resort",
      "rating": "3.9",
      "reviews": "200",
      "description": "Set in landscaped gardens overlooking the pool.",
      "price": "20",
      "discount": "25% OFF",
      "image": "lib/assets/hotel1.jpeg",
    },
    {
      "category": "Hotel",
      "name": "Royal Crown Hotel",
      "rating": "4.3",
      "reviews": "150",
      "description": "Royal Crown Hotel is a joint venture luxury hotel.",
      "price": "28",
      "discount": "",
      "image": "lib/assets/hotel2.jpeg",
    },
    {
      "category": "Hotel",
      "name": "Prana Hotel",
      "rating": "4.5",
      "reviews": "20",
      "description": "The Prana Hotel chain established in 2024.",
      "price": "40",
      "discount": "15% OFF",
      "image": "lib/assets/hotel3.jpeg",
    },
    {
      "category": "Hotel",
      "name": "Sokha Angkor Resort",
      "rating": "4.8",
      "reviews": "1.5k",
      "description": "5-star luxury with the largest saltwater pool.",
      "price": "85",
      "discount": "Special",
      "image": "lib/assets/hotel4.jpeg",
    },
    {
      "category": "Hotel",
      "name": "Lub d Cambodia",
      "rating": "4.6",
      "reviews": "900",
      "description": "Trendy hostel with a pool bar and social vibe.",
      "price": "15",
      "discount": "Budget",
      "image": "lib/assets/hotel5.jpeg",
    },

    // --- FOODS ---
    {
      "category": "Food",
      "name": "Ah-mork",
      "rating": "4.5",
      "reviews": "500",
      "description": "Traditional Cambodian curry steamed in banana leaf.",
      "price": "5",
      "discount": "",
      "image": "lib/assets/food2.jpeg",
    },
    {
      "category": "Food",
      "name": "Bok-Terk-Krerng",
      "rating": "4.8",
      "reviews": "120",
      "description": "A famous Cambodian dipping sauce with fresh vegetables.",
      "price": "5",
      "discount": "10% OFF",
      "image": "lib/assets/food3.jpeg",
    },
    {
      "category": "Food",
      "name": "Nom Banh Chok",
      "rating": "4.7",
      "reviews": "320",
      "description": "Khmer noodles with green fish curry soup.",
      "price": "3",
      "discount": "Popular",
      "image": "lib/assets/food11.jpeg",
    },
    {
      "category": "Food",
      "name": "Beef Lok Lak",
      "rating": "4.6",
      "reviews": "450",
      "description": "Stir-fried beef served with lime and pepper sauce.",
      "price": "6",
      "discount": "",
      "image": "lib/assets/food10.jpeg",
    },
    {
      "category": "Food",
      "name": "Khmer BBQ",
      "rating": "4.9",
      "reviews": "800",
      "description": "Traditional mountain BBQ (Phnom Pleung).",
      "price": "12",
      "discount": "Group Set",
      "image": "lib/assets/food9.jpeg",
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // --- 1. DARK MODE COLORS ---
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final hintColor = isDark ? Colors.white54 : Colors.grey;

    // --- SEARCH LOGIC ---
    final filteredData = _allData.where((item) {
      final matchesCategory = item['category'] == selectedCategory;
      final matchesSearch = item['name'].toString().toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: textColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          AppText.get('app_name'),
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.map_outlined, color: AppColors.primary),
              onPressed: () => Navigator.pushNamed(context, '/map'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // --- SEARCH BAR ---
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            child: Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                style: TextStyle(color: textColor),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: AppText.get('search_hint'),
                  hintStyle: TextStyle(color: hintColor),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.primary,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close, color: hintColor),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = "");
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          // --- TABS ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildAnimatedTab(
                  AppText.get('hotel'),
                  "Hotel",
                  cardColor,
                  textColor,
                ),
                _buildAnimatedTab(
                  AppText.get('food'),
                  "Food",
                  cardColor,
                  textColor,
                ),
                _buildAnimatedTab(
                  AppText.get('plan'),
                  "Plan",
                  cardColor,
                  textColor,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // --- LIST VIEW ---
          Expanded(
            child: filteredData.isEmpty
                ? _buildNoResults(textColor)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      return FadeInSlide(
                        delay: index * 0.1,
                        child: _buildResultCard(
                          filteredData[index],
                          cardColor,
                          textColor,
                          hintColor,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // --- PICTURE 2 STYLE NAVIGATION BAR ---
      bottomNavigationBar: _buildCustomDockNavBar(context, cardColor, isDark),
    );
  }

  // --- CUSTOM DOCK NAV BAR (Like Picture 2) ---
  Widget _buildCustomDockNavBar(
    BuildContext context,
    Color cardColor,
    bool isDark,
  ) {
    return Container(
      height: 100, // Sufficient height for the floating button
      alignment: Alignment.bottomCenter,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // 1. The White Bar
          Container(
            height: 75,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              color: cardColor.withOpacity(isDark ? 0.95 : 1.0),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Home (Inactive - Grey)
                IconButton(
                  icon: const Icon(Icons.home_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/home'),
                ),
                // Explore (ACTIVE - Primary Color)
                IconButton(
                  icon: const Icon(Icons.search_rounded, size: 30),
                  color: AppColors.primary,
                  onPressed: () {}, // Already on Explore
                ),

                const SizedBox(width: 50), // Gap for the center button
                // Statement (Inactive - Grey)
                IconButton(
                  icon: const Icon(Icons.receipt_long_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/statement'),
                ),
                // Profile (Inactive - Grey)
                IconButton(
                  icon: const Icon(Icons.person_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/profile'),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 50,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  color: cardColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(6),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3F4F6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.black87,
                    size: 34,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- NO RESULTS WIDGET ---
  Widget _buildNoResults(Color textColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 60, color: Colors.grey.withOpacity(0.5)),
          const SizedBox(height: 10),
          Text("No results found", style: TextStyle(color: textColor)),
        ],
      ),
    );
  }

  // --- ANIMATED TAB BUTTON ---
  Widget _buildAnimatedTab(
    String displayLabel,
    String dataKey,
    Color cardColor,
    Color textColor,
  ) {
    bool isSelected = selectedCategory == dataKey;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = dataKey;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : cardColor,
          borderRadius: BorderRadius.circular(25),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                  ),
                ],
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : Colors.grey.withOpacity(0.2),
          ),
        ),
        child: Text(
          displayLabel,
          style: TextStyle(
            color: isSelected ? Colors.white : textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // --- CARD WIDGET ---
  Widget _buildResultCard(
    Map<String, dynamic> item,
    Color cardColor,
    Color textColor,
    Color hintColor,
  ) {
    void handleTap() {
      if (item['category'] == 'Plan') {
        Place place = Place(
          title: item['name'] ?? "Unknown",
          location: "Siem Reap, Cambodia",
          rating: double.tryParse(item['rating'].toString()) ?? 4.5,
          imageUrl: item['image'] ?? "",
          price: int.tryParse(item['price'].toString()) ?? 50,
          reviews:
              int.tryParse(
                item['reviews'].toString().replaceAll(RegExp(r'[^0-9]'), ''),
              ) ??
              100,
          description: item['description'] ?? "No description available.",
        );
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PlanGridScreen(place: place)),
        );
      } else if (item['category'] == 'Food') {
        Food food = Food(
          name: item['name'] ?? "Unknown Food",
          location: "Siem Reap, Cambodia",
          rating: item['rating'].toString(),
          price: item['price'].toString(),
          imageUrl: item['image'] ?? "",
          description: item['description'] ?? "Delicious local food.",
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FoodDetailsScreen(food: food),
          ),
        );
      } else if (item['category'] == 'Hotel') {
        Hotel hotel = Hotel(
          title: item['name'] ?? "Unknown Hotel",
          location: "Siem Reap, Cambodia",
          price: int.tryParse(item['price'].toString()) ?? 0,
          rating: double.tryParse(item['rating'].toString()) ?? 0.0,
          reviews:
              int.tryParse(
                item['reviews'].toString().replaceAll(RegExp(r'[^0-9]'), ''),
              ) ??
              0,
          imageUrl: item['image'] ?? "",
          description: item['description'] ?? "No description available.",
        );
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(hotel: hotel)),
        );
      }
    }

    return GestureDetector(
      onTap: handleTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              width: 120,
              height: 130,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(20),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(20),
                ),
                child: Image.asset(
                  item['image'],
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, stack) => Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
            ),

            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          item['rating'],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "(${item['reviews']} reviews)",
                          style: TextStyle(color: hintColor, fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item['description'] ?? "",
                      style: TextStyle(color: hintColor, fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (item['discount'] != null &&
                                item['discount'].toString().isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  item['discount'],
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            // --- PRICE STYLE FIXED ---
                            Text(
                              "\$${item['price']}", // Always display format $0
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: AppColors
                                    .primary, // Matches Home Screen Primary Color
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: handleTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.teal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            AppText.get('book_now'),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Fade In Animation Class (Keep as is)
class FadeInSlide extends StatefulWidget {
  final Widget child;
  final double delay;

  const FadeInSlide({super.key, required this.child, this.delay = 0});

  @override
  State<FadeInSlide> createState() => _FadeInSlideState();
}

class _FadeInSlideState extends State<FadeInSlide>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _translate;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _opacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _translate = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _translate, child: widget.child),
    );
  }
}
