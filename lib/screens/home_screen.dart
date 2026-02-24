import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/settings_manager.dart';
import '../core/user_state.dart';
import '../models/hotel_model.dart';
import '../models/place_model.dart';
import '../models/food_model.dart';
import 'details_screen.dart';
import 'plan_grid_screen.dart';
import 'food_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final PageController _pageController = PageController();

  final List<String> _headerImages = [
    'lib/assets/travel2.jpeg',
    'lib/assets/travel22.jpeg',
    'lib/assets/travel8.jpeg',
  ];

  int _currentHeaderIndex = 0;
  Timer? _timer;
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    // Auto-Run Slider
    _timer = Timer.periodic(const Duration(seconds: 6), (Timer timer) {
      if (_currentHeaderIndex < _headerImages.length - 1) {
        _currentHeaderIndex++;
      } else {
        _currentHeaderIndex = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentHeaderIndex,
          duration: const Duration(milliseconds: 1500),
          curve: Curves.fastOutSlowIn,
        );
      }
    });

    // Scroll Listener
    _scrollController.addListener(() {
      if (_scrollController.offset > 200 && !_isScrolled) {
        setState(() => _isScrolled = true);
      } else if (_scrollController.offset <= 200 && _isScrolled) {
        setState(() => _isScrolled = false);
      }
    });
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // --- SMART NAVIGATION HELPER ---
  void _navigateToCorrectDetail(BuildContext context, Place place) {
    String t = place.title.toLowerCase();

    bool isHotel =
        (t.contains('hotel') ||
        t.contains('resort') ||
        t.contains('lub d') ||
        (t.contains('villa') && !t.contains('village')));

    if (isHotel) {
      Hotel hotel = Hotel(
        title: place.title,
        location: place.location,
        price: place.price,
        rating: place.rating,
        reviews: 100,
        imageUrl: place.imageUrl,
        description: "Experience luxury and comfort at ${place.title}.",
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailsScreen(hotel: hotel)),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PlanGridScreen(place: place)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final subtitleColor = isDark ? Colors.white54 : Colors.grey;

    // --- 1. RESPONSIVE DEVICE SIZING ---
    final size = MediaQuery.of(context).size;
    final safeBottom = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: bgColor,
      extendBody: true,
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              // --- 2. RESPONSIVE HEADER ---
              SliverAppBar(
                expandedHeight: size.height * 0.42,
                floating: false,
                pinned: true,
                backgroundColor: isDark
                    ? const Color(0xFF1E1E1E)
                    : Colors.white,
                elevation: _isScrolled ? 4 : 0,
                shadowColor: Colors.black.withOpacity(0.1),
                leading: Container(
                  margin: const EdgeInsets.all(8),
                  child: CircleAvatar(
                    backgroundColor: _isScrolled
                        ? cardColor
                        : Colors.black.withOpacity(0.2),
                    child: IconButton(
                      icon: Icon(
                        Icons.menu,
                        color: _isScrolled ? textColor : Colors.white,
                        size: 20,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: CircleAvatar(
                      backgroundColor: _isScrolled
                          ? cardColor
                          : Colors.black.withOpacity(0.2),
                      child: IconButton(
                        icon: Icon(
                          Icons.notifications_outlined,
                          color: _isScrolled ? textColor : Colors.white,
                          size: 20,
                        ),
                        onPressed: () =>
                            Navigator.pushNamed(context, '/notifications'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/profile',
                      ).then((_) => _refresh()),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.8),
                            width: 2,
                          ),
                        ),
                        child: const CircleAvatar(
                          backgroundImage: AssetImage(
                            'lib/assets/travel2.jpeg',
                          ),
                          radius: 16,
                        ),
                      ),
                    ),
                  ),
                ],
                title: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _isScrolled ? 1.0 : 0.0,
                ),
                centerTitle: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() => _currentHeaderIndex = index);
                        },
                        itemCount: _headerImages.length,
                        itemBuilder: (context, index) {
                          return Image.asset(
                            _headerImages[index],
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0.6),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: 180,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withOpacity(0.6),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 80,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [bgColor.withOpacity(0.0), bgColor],
                            ),
                          ),
                        ),
                      ),
                      // Text overlay
                      Positioned(
                        bottom: 120,
                        left: 24,
                        right: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 10,
                                  sigmaY: 10,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  color: Colors.white.withOpacity(0.15),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.orangeAccent,
                                        size: 14,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        "Siem Reap, Cambodia",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            FadeInSlide(
                              delay: 0.1,
                              child: Text(
                                "Good Morning,",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            FadeInSlide(
                              delay: 0.2,
                              child: Text(
                                UserState.currentUserName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 34,
                                  fontWeight: FontWeight.w800,
                                  height: 1.1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(40),
                  child: Transform.translate(
                    offset: const Offset(0, 35),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Hero(
                        tag: 'searchBar',
                        child: _buildStaticSearchBar(context, isDark),
                      ),
                    ),
                  ),
                ),
              ),

              const SliverGap(45),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ), // Adjusted outer padding
                  child: FadeInSlide(
                    delay: 0.3,
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildCategoryItem(
                            Icons.bed_rounded,
                            AppText.get('hotel'),
                            AppColors.teal,
                            () => Navigator.pushNamed(
                              context,
                              '/explore',
                              arguments: 'Hotel',
                            ),
                          ),
                        ),
                        Expanded(
                          child: _buildCategoryItem(
                            Icons.restaurant_menu_rounded,
                            AppText.get('food'),
                            Colors.orange,
                            () => Navigator.pushNamed(context, '/food_list'),
                          ),
                        ),
                        Expanded(
                          child: _buildCategoryItem(
                            Icons.map_outlined,
                            AppText.get('plan'),
                            Colors.blue,
                            () => Navigator.pushNamed(
                              context,
                              '/explore',
                              arguments: 'Plan',
                            ),
                          ),
                        ),
                        Expanded(
                          child: _buildCategoryItem(
                            Icons.flight_takeoff_rounded,
                            "Flight",
                            Colors.redAccent,
                            () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SliverGap(32),

              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  AppText.get('top_rated'),
                  textColor,
                  () => Navigator.pushNamed(context, '/explore'),
                ),
              ),
              SliverToBoxAdapter(
                child: _buildHorizontalList(
                  dummyPlaces.where((p) => p.rating >= 4.8).toList(),
                  size,
                ),
              ),

              const SliverGap(16),

              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  AppText.get('best_foods'),
                  textColor,
                  () => Navigator.pushNamed(context, '/food_list'),
                ),
              ),
              SliverToBoxAdapter(
                child: _buildFoodList(dummyFoods, cardColor, textColor, size),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                  child: Text(
                    AppText.get('all_siemreap'),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final place = dummyPlaces[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 10,
                    ),
                    child: _buildWideCard(
                      context,
                      place,
                      cardColor,
                      textColor,
                      subtitleColor,
                    ),
                  );
                }, childCount: dummyPlaces.length),
              ),

              SliverGap(120 + safeBottom), // Safe Area Padding at Bottom
            ],
          ),
        ],
      ),
      bottomNavigationBar: _buildCustomDockNavBar(
        context,
        cardColor,
        isDark,
        safeBottom,
      ),
    );
  }

  // ==================== WIDGET BUILDERS ====================

  Widget _buildStaticSearchBar(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.pushNamed(context, '/map'),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: AppColors.primary, size: 28),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min, // Prevents collapsing
                    children: [
                      Text(
                        "Where to next?",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Anywhere • Any Week • Add Guests",
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white54 : Colors.grey[500],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.withOpacity(0.2)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // --- RESPONSIVE LIST SIZING ---
  Widget _buildHorizontalList(List<Place> places, Size size) {
    return Container(
      height: size.height * 0.32,
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 24),
        physics: const BouncingScrollPhysics(),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return Padding(
            padding: const EdgeInsets.only(right: 20, bottom: 20),
            child: PulsingShadowCard(
              shadowColor: Colors.black,
              child: GestureDetector(
                onTap: () => _navigateToCorrectDetail(context, place),
                child: Container(
                  width: size.width * 0.55, // Responsive width
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    image: DecorationImage(
                      image: AssetImage(place.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.8),
                            ],
                            stops: const [0.5, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        right: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                              maxLines: 1,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: Colors.white70,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    place.location,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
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
            ),
          );
        },
      ),
    );
  }

  // --- RESPONSIVE FOOD LIST ---
  Widget _buildFoodList(
    List<Food> foods,
    Color cardColor,
    Color textColor,
    Size size,
  ) {
    return Container(
      height: size.height * 0.28, // Responsive Height
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 24),
        physics: const BouncingScrollPhysics(),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];
          return Padding(
            padding: const EdgeInsets.only(right: 16, bottom: 20),
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FoodDetailsScreen(food: food),
                ),
              ),
              child: Container(
                width: size.width * 0.4, // Responsive Width
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.15),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Expanded(
                      flex: 3,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                        child: Image.asset(
                          food.imageUrl,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              food.name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: textColor,
                                fontSize: 15,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "\$${food.price}",
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                                Icon(
                                  Icons.add_circle_rounded,
                                  color: AppColors.primary,
                                  size: 24,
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
            ),
          );
        },
      ),
    );
  }

  Widget _buildWideCard(
    BuildContext context,
    Place place,
    Color cardColor,
    Color textColor,
    Color subtitleColor,
  ) {
    return GestureDetector(
      onTap: () => _navigateToCorrectDetail(context, place),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                place.imageUrl,
                width: 85,
                height: 85,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14, color: subtitleColor),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          place.location,
                          style: TextStyle(fontSize: 13, color: subtitleColor),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- SAFE AREA BOTTOM DOCK ---
  Widget _buildCustomDockNavBar(
    BuildContext context,
    Color cardColor,
    bool isDark,
    double safeBottom,
  ) {
    return Container(
      height: 100 + safeBottom, // Includes iOS home bar spacing
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.only(bottom: safeBottom), // Shifts content up
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 75,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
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
                IconButton(
                  icon: const Icon(Icons.home_rounded, size: 30),
                  color: AppColors.primary,
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.search_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/explore'),
                ),
                const SizedBox(width: 50),
                IconButton(
                  icon: const Icon(Icons.receipt_long_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/statement'),
                ),
                IconButton(
                  icon: const Icon(Icons.person_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(
                    context,
                    '/profile',
                  ).then((_) => _refresh()),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 45, // Adjusted slightly
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/explore'),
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

  Widget _buildSmallStickySearchBar(BuildContext context, bool isDark) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[800] : const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Text(
            "Where to next?",
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    Color textColor,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: const Text(
              "View All",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Fade / Pulsing Animation Classes
class PulsingShadowCard extends StatefulWidget {
  final Widget child;
  final Color shadowColor;
  const PulsingShadowCard({
    super.key,
    required this.child,
    this.shadowColor = Colors.black,
  });
  @override
  State<PulsingShadowCard> createState() => _PulsingShadowCardState();
}

class _PulsingShadowCardState extends State<PulsingShadowCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 8.0, end: 18.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: widget.shadowColor.withOpacity(0.15),
                blurRadius: _animation.value,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: widget.child,
        );
      },
    );
  }
}

class SliverGap extends StatelessWidget {
  final double height;
  const SliverGap(this.height, {super.key});
  @override
  Widget build(BuildContext context) =>
      SliverToBoxAdapter(child: SizedBox(height: height));
}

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
      duration: const Duration(milliseconds: 800),
    );
    _opacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _translate = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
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
  Widget build(BuildContext context) => FadeTransition(
    opacity: _opacity,
    child: SlideTransition(position: _translate, child: widget.child),
  );
}
