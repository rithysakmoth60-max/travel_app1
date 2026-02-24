import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add intl: ^0.19.0 to pubspec.yaml if needed for formatting
import '../core/constants.dart';
import '../core/user_state.dart'; // Import to update global user name

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // --- 1. CONTROLLERS FOR TEXT FIELDS ---
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;

  // --- 2. STATE VARIABLES ---
  String _gender = "Male"; // Default gender selection
  DateTime? _selectedDate; // Variable to store selected date

  @override
  void initState() {
    super.initState();
    // Pre-fill data (Simulating fetching existing user data)
    _nameController = TextEditingController(text: UserState.currentUserName);
    _phoneController = TextEditingController(text: "012 345 678");
    _addressController = TextEditingController(text: "Siem Reap, Cambodia");
    _selectedDate = DateTime(2000, 1, 1); // Default dummy date
  }

  @override
  void dispose() {
    // Clean up controllers to free memory
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  // --- 3. DATE PICKER LOGIC ---
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1950), // Earliest date
      lastDate: DateTime.now(), // Latest date (today)
      builder: (context, child) {
        // Custom Theme for Date Picker
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: AppColors.primary,
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
            buttonTheme: const ButtonThemeData(
              textTheme: ButtonTextTheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // --- 4. SAVE FUNCTION ---
  void _saveProfile() {
    // A. Update Global State Name
    if (_nameController.text.isNotEmpty) {
      UserState.currentUserName = _nameController.text;
    }

    // B. Show Success Message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Profile updated successfully!"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    // C. Go back to previous screen
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Format Date String for Display
    String dateText = _selectedDate == null
        ? "Select Date"
        : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}";

    return Scaffold(
      backgroundColor: const Color(0xFF0084FF), // Solid Blue Background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // --- AVATAR EDIT SECTION ---
            GestureDetector(
              onTap: () {
                // Placeholder for camera logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Open Camera/Gallery")),
                );
              },
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'lib/assets/travel1.jpeg', // Your profile image asset
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.grey,
                            ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.black87,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Edit Profile Photo",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 30),

            // --- FORM FIELDS ---

            // 1. Full Name
            _buildLabel("Full Name"),
            _buildTextField(
              controller: _nameController,
              hint: "Enter Full Name",
              icon: Icons.person_outline,
            ),

            // 2. Date of Birth (Clickable)
            _buildLabel("Date of birth"),
            GestureDetector(
              onTap: () => _selectDate(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dateText,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const Icon(
                      Icons.calendar_today,
                      color: Colors.grey,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),

            // 3. Gender (Radio Buttons)
            _buildLabel("Gender"),
            Row(
              children: [
                Expanded(child: _buildRadio("Male")),
                const SizedBox(width: 20),
                Expanded(child: _buildRadio("Female")),
              ],
            ),

            // 4. Mobile Number
            _buildLabel("Mobile Number"),
            _buildTextField(
              controller: _phoneController,
              hint: "Enter Phone number",
              icon: Icons.phone_android,
              inputType: TextInputType.phone,
            ),

            // 5. Address
            _buildLabel("Address"),
            _buildTextField(
              controller: _addressController,
              hint: "Enter Address",
              icon: Icons.location_on_outlined,
            ),

            const SizedBox(height: 40),

            // --- SAVE BUTTON ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.teal, // Teal color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
                onPressed: _saveProfile,
                child: const Text(
                  "Save Changes",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- HELPER: Label Text ---
  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0, top: 16.0),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // --- HELPER: Text Input Field ---
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType inputType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        keyboardType: inputType,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  // --- HELPER: Custom Radio Button ---
  Widget _buildRadio(String value) {
    bool isSelected = _gender == value;
    return GestureDetector(
      onTap: () => setState(() => _gender = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: AppColors.teal, width: 2)
              : Border.all(color: Colors.transparent, width: 2),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? AppColors.teal : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              value,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.black54,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
