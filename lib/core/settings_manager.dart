import 'package:flutter/material.dart';

// 1. Manages Theme & Language State
class SettingsManager {
  // We use ValueNotifier so screens can listen to changes instantly
  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier(
    ThemeMode.light,
  );
  static final ValueNotifier<Locale> locale = ValueNotifier(const Locale('en'));

  // Toggle between Light and Dark mode
  static void toggleTheme(bool isDark) {
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  // Change Language (en = English, km = Khmer)
  static void changeLanguage(String code) {
    locale.value = Locale(code);
  }
}

// 2. Translations Dictionary
class AppText {
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // General
      'app_name': 'Explore Cambodia',
      'welcome': 'Welcome,',
      'search_hint': 'Search places, hotels...',
      'book_now': 'Book Now',
      'booking': 'Booking',
      'view_all': 'View All',
      'done': 'Done',

      // Tabs / Categories
      'hotel': 'Hotel',
      'hotels': 'Hotels',
      'food': 'Food',
      'foods': 'Foods',
      'plan': 'Plan',
      'villas': 'Villas',

      // Home Sections
      'temples': 'Ancient Temples',
      'nature': 'Nature & Adventure',
      'city': 'City & Nightlife',
      'top_rated': 'Top Rated Places',
      'all_siemreap': 'All Siem Reap',
      'best_foods': 'Best Foods',
      'best_hotels': 'Best Hotels',

      // Statement Screen
      'booking_statements': 'Booking Statements',
      'no_bookings': 'No bookings yet',

      // Profile Menu
      'profile': 'My Profile',
      'account': 'My Account',
      'general': 'General',
      'personal_info': 'Personal Information',
      'wallet': 'My Wallet',
      'wishlist': 'Saved / Wishlist',
      'reviews': 'My Reviews',
      'notifications': 'Notifications',
      'language': 'Language',
      'security': 'Security & Password',
      'dark_mode': 'Dark Mode',
      'help': 'Help & Support',
      'about': 'About App',
      'logout': 'Log Out',
      'gold_member': 'Gold Member',
      'support': 'Support',
      'preferences': 'Preferences',
    },
    'km': {
      // Khmer Translations
      // General
      'app_name': 'ស្វែងយល់ពីកម្ពុជា',
      'welcome': 'សូមស្វាគមន៍,',
      'search_hint': 'ស្វែងរកទីកន្លែង, សណ្ឋាគារ...',
      'book_now': 'កក់ឥឡូវនេះ',
      'booking': 'ការកក់',
      'view_all': 'មើលទាំងអស់',
      'done': 'រួចរាល់',

      // Tabs / Categories
      'hotel': 'សណ្ឋាគារ',
      'hotels': 'សណ្ឋាគារ',
      'food': 'អាហារ',
      'foods': 'អាហារ',
      'plan': 'ដំណើរកម្សាន្ត',
      'villas': 'វីឡា',

      // Home Sections
      'temples': 'ប្រាសាទបុរាណ',
      'nature': 'ធម្មជាតិ & ផ្សងព្រេង',
      'city': 'ទីក្រុង & រាត្រី',
      'top_rated': 'កន្លែងពេញនិយម',
      'all_siemreap': 'សៀមរាបទាំងមូល',
      'best_foods': 'ម្ហូបឆ្ងាញ់ៗ',
      'best_hotels': 'សណ្ឋាគារល្អបំផុត',

      // Statement Screen
      'booking_statements': 'របាយការណ៍ការកក់',
      'no_bookings': 'មិនទាន់មានការកក់ទេ',

      // Profile Menu
      'profile': 'ប្រវត្តិរូប',
      'account': 'គណនីរបស់ខ្ញុំ',
      'general': 'ទូទៅ',
      'personal_info': 'ព័ត៌មានផ្ទាល់ខ្លួន',
      'wallet': 'កាបូបលុយ',
      'wishlist': 'កន្លែងរក្សាទុក',
      'reviews': 'ការវាយតម្លៃ',
      'notifications': 'ការជូនដំណឹង',
      'language': 'ភាសា',
      'security': 'សុវត្ថិភាព',
      'dark_mode': 'មុខងារងងឹត',
      'help': 'មជ្ឈមណ្ឌលជំនួយ',
      'about': 'អំពីកម្មវិធី',
      'logout': 'ចាកចេញ',
      'gold_member': 'សមាជិកមាស',
      'support': 'ជំនួយ',
      'preferences': 'ចំណង់ចំណូលចិត្ត',
    },
  };

  static String get(String key) {
    String langCode = SettingsManager.locale.value.languageCode;
    return _localizedValues[langCode]?[key] ?? key;
  }
}
