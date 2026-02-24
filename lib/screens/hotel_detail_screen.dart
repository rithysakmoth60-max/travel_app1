import 'package:flutter/material.dart';
import 'dart:ui';
import '../core/constants.dart';
import '../models/hotel_model.dart';
import 'booking_confirm_screen.dart';

class DetailsScreen extends StatefulWidget {
  final Hotel hotel;

  const DetailsScreen({super.key, required this.hotel});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen>
    with SingleTickerProviderStateMixin {
  // --- PROFESSIONAL COLOR PALETTE ---
  static const Color kPrimaryColor = Color(0xFF2563EB); // Tech Blue
  static const Color kTextPrimary = Color(0xFF1E293B); // Slate 800
  static const Color kTextSecondary = Color(0xFF64748B); // Slate 500
  static const Color kSurfaceColor = Color(0xFFF1F5F9); // Slate 100

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart));

    // Start Animation on Load
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final imageHeight = size.height * 0.45;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- 1. HERO HEADER IMAGE ---
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: imageHeight,
            child: Hero(
              tag: widget.hotel.imageUrl,
              child: Image.asset(widget.hotel.imageUrl, fit: BoxFit.cover),
            ),
          ),

          // --- 2. TOP NAVIGATION ---
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildGlassBtn(
                      Icons.arrow_back,
                      () => Navigator.pop(context),
                    ),
                    _buildGlassBtn(Icons.bookmark_border, () {}),
                  ],
                ),
              ),
            ),
          ),

          // --- 3. ANIMATED DETAILS SHEET ---
          Positioned(
            top: size.height * 0.4,
            bottom: 0,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: _slideAnimation,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 30,
                      offset: const Offset(0, -10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Drag Handle
                    const SizedBox(height: 12),
                    Container(
                      width: 48,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    // Content
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          20,
                          24,
                          20,
                          100,
                        ), // Adjusted padding for smaller screens
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // --- TITLE & PRICE SECTION ---
                              _buildAnimatedItem(
                                delay: 0,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Title takes available space
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.hotel.title,
                                            style: const TextStyle(
                                              fontSize:
                                                  24, // Slightly scaled down to prevent overflow
                                              fontWeight: FontWeight.w700,
                                              color: kTextPrimary,
                                              letterSpacing: -0.5,
                                              height: 1.2,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.location_on_outlined,
                                                size: 16,
                                                color: kTextSecondary,
                                              ),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  widget.hotel.location,
                                                  style: const TextStyle(
                                                    color: kTextSecondary,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // Price Tag (Responsive fix)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: kPrimaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize
                                            .min, // Prevents collapsing bugs
                                        children: [
                                          Text(
                                            "\$${widget.hotel.price}",
                                            style: const TextStyle(
                                              fontSize:
                                                  20, // Scaled for smaller phones
                                              fontWeight: FontWeight.w800,
                                              color: kPrimaryColor,
                                            ),
                                          ),
                                          const Text(
                                            "/ night",
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: kTextSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              // --- METRICS ROW (FIX: Changed Row to Wrap to prevent overflow) ---
                              _buildAnimatedItem(
                                delay: 100,
                                child: Wrap(
                                  spacing: 10, // Horizontal gap
                                  runSpacing:
                                      10, // Vertical gap if it wraps to next line
                                  children: [
                                    _buildMetricChip(
                                      Icons.star_rounded,
                                      "${widget.hotel.rating}",
                                      Colors.amber.shade700,
                                    ),
                                    _buildMetricChip(
                                      Icons.chat_bubble_outline,
                                      "${widget.hotel.reviews} Reviews",
                                      kTextSecondary,
                                    ),
                                    _buildMetricChip(
                                      Icons.verified_outlined,
                                      "Verified",
                                      Colors.green.shade600,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24),
                              Divider(height: 1, color: Colors.grey.shade200),
                              const SizedBox(height: 24),

                              // --- OVERVIEW ---
                              _buildAnimatedItem(
                                delay: 200,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "About this place",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: kTextPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      widget.hotel.description.isNotEmpty
                                          ? widget.hotel.description
                                          : "Nestled in the heart of the city, this destination blends modern luxury with authentic local charm. Enjoy state-of-the-art amenities, breathtaking views, and a curated experience designed for the discerning traveler.",
                                      style: const TextStyle(
                                        color: kTextSecondary,
                                        fontSize:
                                            14, // Better readability on small screens
                                        height: 1.6,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24),

                              // --- AMENITIES ---
                              _buildAnimatedItem(
                                delay: 300,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Amenities",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: kTextPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      clipBehavior: Clip.none,
                                      child: Row(
                                        children: [
                                          _buildProAmenity(
                                            Icons.wifi,
                                            "Fast Wifi",
                                          ),
                                          const SizedBox(width: 12),
                                          _buildProAmenity(
                                            Icons.pool_rounded,
                                            "Pool",
                                          ),
                                          const SizedBox(width: 12),
                                          _buildProAmenity(
                                            Icons.coffee_rounded,
                                            "Coffee",
                                          ),
                                          const SizedBox(width: 12),
                                          _buildProAmenity(
                                            Icons.local_parking_rounded,
                                            "Parking",
                                          ),
                                          const SizedBox(width: 12),
                                          _buildProAmenity(
                                            Icons.ac_unit_rounded,
                                            "AC",
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24),

                              // --- GALLERY ---
                              _buildAnimatedItem(
                                delay: 400,
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Gallery",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            color: kTextPrimary,
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {},
                                          style: TextButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            minimumSize: Size.zero,
                                            tapTargetSize: MaterialTapTargetSize
                                                .shrinkWrap,
                                          ),
                                          child: const Text(
                                            "View All",
                                            style: TextStyle(
                                              color: kPrimaryColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 80,
                                      child: ListView(
                                        scrollDirection: Axis.horizontal,
                                        children: [
                                          _buildGalleryThumb(
                                            widget.hotel.imageUrl,
                                          ),
                                          _buildGalleryThumb(
                                            "lib/assets/hotel1.jpeg",
                                          ),
                                          _buildGalleryThumb(
                                            "lib/assets/hotel2.jpeg",
                                          ),
                                          _buildGalleryThumb(
                                            "lib/assets/hotel3.jpeg",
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
                    ),
                  ],
                ),
              ),
            ),
          ),

          // --- 4. FLOATING BOOK BUTTON (Responsive Fix) ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  16,
                  20,
                  20,
                ), // Adjusted padding to fit small screens better
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey.shade100)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false, // Only apply safe area at the bottom
                  child: SizedBox(
                    height: 56, // Fixed height for the button
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                BookingConfirmScreen(hotel: widget.hotel),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Book Now",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- HELPER: STAGGERED ANIMATION ---
  Widget _buildAnimatedItem({required int delay, required Widget child}) {
    return FutureBuilder(
      future: Future.delayed(Duration(milliseconds: delay)),
      builder: (context, snapshot) {
        return AnimatedOpacity(
          duration: const Duration(milliseconds: 500),
          opacity: snapshot.connectionState == ConnectionState.done ? 1.0 : 0.0,
          curve: Curves.easeIn,
          child: AnimatedSlide(
            duration: const Duration(milliseconds: 500),
            offset: snapshot.connectionState == ConnectionState.done
                ? Offset.zero
                : const Offset(0, 0.1),
            curve: Curves.easeOut,
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildGlassBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.5),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              size: 22,
              color: _DetailsScreenState.kTextPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricChip(IconData icon, String label, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _DetailsScreenState.kSurfaceColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.transparent),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _DetailsScreenState.kTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProAmenity(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24, color: _DetailsScreenState.kPrimaryColor),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _DetailsScreenState.kTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryThumb(String path) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (c, e, s) => const Center(
            child: Icon(
              Icons.image_not_supported,
              size: 16,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
