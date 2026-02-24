import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/place_model.dart';
import 'plan_confirm_screen.dart';

class PlanDetailScreen extends StatefulWidget {
  final Place place;

  const PlanDetailScreen({super.key, required this.place});

  @override
  State<PlanDetailScreen> createState() => _PlanDetailScreenState();
}

class _PlanDetailScreenState extends State<PlanDetailScreen> {
  int _currentImageIndex = 0;
  late PageController _pageController;
  late List<String> _imageUrls;

  // Colors matching the screenshot exactly
  final Color _blueColor = const Color(0xFF0D6EFD); // Exact blue
  final Color _cyanColor = const Color(0xFF13C7A5); // Cyan book now
  final Color _greenScore = const Color(0xFF28C76F); // Green score ring
  final Color _textDark = const Color(0xFF2D2D2D);
  final Color _textGrey = const Color(0xFF6B6B6B);

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _imageUrls = [
      widget.place.imageUrl,
      widget.place.imageUrl,
      widget.place.imageUrl,
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100), // Space for bottom bar
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 1. IMMERSIVE HEADER ---
                SizedBox(
                  height: 280,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      // Image Slider
                      PageView.builder(
                        controller: _pageController,
                        itemCount: _imageUrls.length,
                        onPageChanged: (index) {
                          setState(() => _currentImageIndex = index);
                        },
                        itemBuilder: (context, index) {
                          return Image.asset(
                            _imageUrls[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(color: Colors.grey[300]),
                          );
                        },
                      ),
                      // Top Gradient for icons
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.5),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.4],
                          ),
                        ),
                      ),
                      // Bottom Gradient for Text
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: 140,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withOpacity(0.9),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Top Actions (Back & Share)
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    icon: const Icon(
                                      Icons.arrow_back_ios,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    widget.place.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                icon: const Icon(
                                  Icons.share_outlined,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Bottom Info Overlay
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Rating Left
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      widget.place.rating.toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  "85/100 people liked this",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            // Location Right
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  widget.place.location.length > 25
                                      ? "${widget.place.location.substring(0, 25)}..."
                                      : widget.place.location,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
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

                // --- 2. TAB BUTTONS ---
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildTabBtn("Review (106)", isActive: false),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTabBtn("Photo (10)", isActive: false),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTabBtn("Near by (24)", isActive: true),
                      ),
                    ],
                  ),
                ),

                // --- 3. LOCATION OVERVIEW ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "LOCATION OVER VIEW",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.place.description.isNotEmpty
                            ? widget.place.description
                            : "Pub Street is situated in the most walkable part of Siem Reap city. It is officially known as Street 08, but the 'Pub Street' area actually encompasses several surrounding alleys and parallel streets.",
                        style: TextStyle(
                          color: _textGrey,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // --- 4. HOTEL LOCATION SCORE ---
                      Text(
                        "HOTEL LOCATION SCORE",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          // Custom Score Ring
                          SizedBox(
                            height: 65,
                            width: 65,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                CircularProgressIndicator(
                                  value: 0.78, // 3.9 out of 5 approximation
                                  strokeWidth: 4,
                                  backgroundColor: Colors.grey.shade200,
                                  color: _greenScore,
                                ),
                                Text(
                                  widget.place.rating.toString(),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: _textDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              "Good location overall for sightseeing,\nrecreation, and getting around",
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Distance Indicators
                      _buildDistanceRow(
                        Icons.camera_alt_outlined,
                        "3.8 Great for promximity things to do.",
                      ),
                      _buildDistanceRow(
                        Icons.flight_takeoff,
                        "57 mins → Siem Reap Angkor International Airport.",
                      ),
                      _buildDistanceRow(
                        Icons.directions_car_outlined,
                        "7 mins → PubStreet.",
                      ),

                      const SizedBox(height: 16),
                      Text(
                        "Scores are calculated based on data from google Maps and\nevaluate the hotel's proximity to nearby things to do,\ntransportation and airport.",
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Directions Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Pubstreet,SiemReab",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: _textDark,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.turn_right,
                                color: _blueColor,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Directions",
                                style: TextStyle(
                                  color: _blueColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // --- 5. THINGS TO DO ---
                      Text(
                        "THINGS TO DO",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 16),

                      _buildThingToDoCard(
                        "Pubstreet Food,SiemReab",
                        "Siem Reap Grilled Squid is the smoky\nheartbeat of Pub Street.",
                        "4.4",
                        "(1,649)",
                        "6 min",
                        "lib/assets/food9.jpeg", // Ensure this asset exists
                      ),
                      _buildThingToDoCard(
                        "PubStreet SkyBar,SiemReab",
                        "The range of different cocktails and\npresentation was amazing. The live music\nwas good and not too loud.",
                        "4.4",
                        "(1,649)",
                        "6 min",
                        "lib/assets/travel20.jpeg", // Ensure this asset exists
                      ),
                    ],
                  ),
                ),

                // --- 6. MAP IMAGE ---
                Image.asset(
                  'lib/assets/map.jpeg',
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 220,
                    width: double.infinity,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(Icons.map, size: 50, color: Colors.grey),
                    ),
                  ),
                ),
                // Extra space so the map isn't hidden behind the blue bar
                const SizedBox(height: 80),
              ],
            ),
          ),

          // --- 7. BOTTOM BOOKING BAR ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: _blueColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "\$${widget.place.price}",
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const TextSpan(
                            text: " /pack",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PlanConfirmScreen(place: widget.place),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _cyanColor,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Text(
                            "Book Now",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 18,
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
    );
  }

  // --- WIDGET HELPERS ---

  Widget _buildTabBtn(String title, {required bool isActive}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isActive ? _blueColor : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isActive ? _blueColor : _blueColor.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : _blueColor,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildDistanceRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: _blueColor.withOpacity(0.5), size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(text, style: TextStyle(color: _textDark, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildThingToDoCard(
    String title,
    String desc,
    String rating,
    String reviews,
    String distance,
    String imgPath,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imgPath,
                width: 85,
                height: 85,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 85,
                  height: 85,
                  color: Colors.grey[200],
                  child: const Icon(Icons.image, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                      height: 1.3,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Rating Column
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Rating $reviews",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                rating,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: _textDark,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // Distance Column
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Distance",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.directions_car,
                                color: _blueColor.withOpacity(0.5),
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                distance,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: _textDark,
                                ),
                              ),
                            ],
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
    );
  }
}
