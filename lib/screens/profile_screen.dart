import 'package:flutter/material.dart';
import 'package:travel_app1/core/settings_manager.dart';
import '../core/constants.dart'; // Ensure AppColors is imported
import '../core/user_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // --- LANGUAGE POPUP ---
  void _showLanguageDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Text(
              "Select Language / ជ្រើសរើសភាសា",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Text("🇺🇸", style: TextStyle(fontSize: 24)),
              title: const Text("English (US)"),
              trailing: SettingsManager.locale.value.languageCode == 'en'
                  ? const Icon(Icons.check_circle, color: Colors.blue)
                  : null,
              onTap: () {
                SettingsManager.changeLanguage('en');
                Navigator.pop(context);
                setState(() {}); // Rebuild UI
              },
            ),
            ListTile(
              leading: const Text("🇰🇭", style: TextStyle(fontSize: 24)),
              title: const Text("Khmer (ខ្មែរ)"),
              trailing: SettingsManager.locale.value.languageCode == 'km'
                  ? const Icon(Icons.check_circle, color: Colors.blue)
                  : null,
              onTap: () {
                SettingsManager.changeLanguage('km');
                Navigator.pop(context);
                setState(() {}); // Rebuild UI
              },
            ),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }

  // Helper for placeholder navigation
  void _navigateTo(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PlaceholderPage(title: title)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Check Dark Mode Status
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color bgColor = Theme.of(context).scaffoldBackgroundColor;
    Color cardColor = Theme.of(context).cardColor;
    Color textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      extendBody: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 240,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0084FF),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.arrow_back_ios,
                                color: Colors.white,
                                size: 20,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                            Text(
                              AppText.get('profile'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.settings,
                                color: Colors.white,
                              ),
                              onPressed: () => _navigateTo("Global Settings"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // 2. Profile Card
                Positioned(
                  bottom: -60,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Avatar
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            image: const DecorationImage(
                              image: AssetImage('lib/assets/travel2.jpeg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                UserState.currentUserName,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${UserState.currentUserName.replaceAll(' ', '').toLowerCase()}@gmail.com",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[600],
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  AppText.get('gold_member'),
                                  style: const TextStyle(
                                    color: Colors.amber,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),

            // --- MENU SECTIONS ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- ACCOUNT SECTION ---
                  Text(
                    AppText.get('account'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSettingsTile(
                          Icons.person_outline,
                          AppText.get('personal_info'),
                          () async {
                            await Navigator.pushNamed(context, '/edit_profile');
                            setState(() {});
                          },
                          textColor: textColor,
                        ),
                        _buildDivider(isDark),
                        _buildSettingsTile(
                          Icons.account_balance_wallet_outlined,
                          AppText.get('wallet'),
                          () => _navigateTo("My Wallet"),
                          trailingText: "\$125.00",
                          textColor: textColor,
                        ),
                        _buildDivider(isDark),
                        _buildSettingsTile(
                          Icons.favorite_border,
                          AppText.get('wishlist'),
                          () => _navigateTo("Wishlist"),
                          textColor: textColor,
                        ),
                        _buildDivider(isDark),
                        _buildSettingsTile(
                          Icons.star_outline,
                          AppText.get('reviews'),
                          () => _navigateTo("Reviews"),
                          textColor: textColor,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- GENERAL SECTION ---
                  Text(
                    AppText.get('general'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSettingsTile(
                          Icons.notifications_outlined,
                          AppText.get('notifications'),
                          () => Navigator.pushNamed(context, '/notifications'),
                          textColor: textColor,
                        ),
                        _buildDivider(isDark),
                        // --- LANGUAGE TILE ---
                        _buildSettingsTile(
                          Icons.language_outlined,
                          AppText.get('language'),
                          _showLanguageDialog,
                          trailingText:
                              SettingsManager.locale.value.languageCode == 'en'
                              ? "English"
                              : "ខ្មែរ",
                          textColor: textColor,
                        ),
                        _buildDivider(isDark),
                        // --- DARK MODE SWITCH ---
                        _buildSettingsTile(
                          Icons.dark_mode_outlined,
                          AppText.get('dark_mode'),
                          () {
                            SettingsManager.toggleTheme(!isDark);
                          },
                          isSwitch: true,
                          switchValue: isDark,
                          textColor: textColor,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- PREFERENCES ---
                  Text(
                    AppText.get('preferences'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSettingsTile(
                          Icons.help_outline,
                          AppText.get('help'),
                          () => _navigateTo("Help Center"),
                          textColor: textColor,
                        ),
                        _buildDivider(isDark),
                        _buildSettingsTile(
                          Icons.logout,
                          AppText.get('logout'),
                          () => Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/login',
                            (route) => false,
                          ),
                          isDestructive: true,
                          textColor: textColor,
                        ),
                      ],
                    ),
                  ),
                  // Increased padding for the Floating Nav Bar
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ],
        ),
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
      height: 100,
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
                // Explore (Inactive - Grey)
                IconButton(
                  icon: const Icon(Icons.search_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/explore'),
                ),

                const SizedBox(width: 50), // Gap for the center button
                // Statement (Inactive - Grey)
                IconButton(
                  icon: const Icon(Icons.receipt_long_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/statement'),
                ),
                // Profile (ACTIVE - Primary Color)
                IconButton(
                  icon: const Icon(Icons.person_rounded, size: 30),
                  color: AppColors.primary, // ACTIVE COLOR
                  onPressed: () {}, // Already on Profile
                ),
              ],
            ),
          ),

          // 2. The Center Plus Button
          Positioned(
            bottom: 50,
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

  // --- HELPER WIDGETS ---

  Widget _buildSettingsTile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
    bool isSwitch = false,
    bool switchValue = false,
    String? trailingText,
    required Color textColor,
  }) {
    return ListTile(
      onTap: isSwitch ? onTap : onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withOpacity(0.1)
              : const Color(0xFF0084FF).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : const Color(0xFF0084FF),
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
          color: isDestructive ? Colors.red : textColor,
        ),
      ),
      trailing: isSwitch
          ? Switch(
              value: switchValue,
              onChanged: (val) => onTap(),
              activeColor: const Color(0xFF0084FF),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (trailingText != null)
                  Text(
                    trailingText,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                if (trailingText != null) const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.grey,
                ),
              ],
            ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      height: 1,
      thickness: 0.5,
      indent: 60,
      color: isDark ? Colors.grey[800] : const Color(0xFFEEEEEE),
    );
  }
}

// --- PLACEHOLDER PAGE ---
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
        title: Text(
          title,
          style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction, size: 60, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              "Coming Soon",
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
