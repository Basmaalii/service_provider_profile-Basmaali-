import 'package:flutter/material.dart';

// Definining the specific colors from the design
const Color primaryBlue = Color(0xFF2879F4); // The vibrant blue color
const Color backgroundGrey = Color(0xFFF0F2F5); // Light grey background
const Color lightGreyShadow = Color(0xFFD9D9D9); // Shadow for a raised effect

// --- Reusable Widget for Card List Items (Enhanced Shadow and Padding) ---
class ProfileCardListItem extends StatelessWidget {
  final String title;
  final Widget leadingWidget;
  final VoidCallback? onTap;
  final bool isLogout;
  final Color arrowColor;

  const ProfileCardListItem({
    Key? key,
    required this.title,
    required this.leadingWidget,
    this.onTap,
    this.isLogout = false,
    this.arrowColor = primaryBlue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 16,
      ), // Generous spacing between cards
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        // Applying dual shadows for a modern, lifted look
        boxShadow: [
          // Bottom/Outer Shadow (Darker, more blurry)
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
          // Top/Inner Shadow (Lighter, subtle)
          BoxShadow(
            color: Colors.white.withOpacity(0.8),
            blurRadius: 1,
            offset: const Offset(-1, -1),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        // Fine-tuning the internal padding to match the generous space in the image
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        minVerticalPadding: 10,

        leading: leadingWidget,

        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isLogout ? FontWeight.w500 : FontWeight.w600,
            color: Colors.black87,
          ),
        ),

        trailing: isLogout
            ? null
            : Icon(Icons.arrow_forward_ios, size: 18, color: arrowColor),
      ),
    );
  }
}

// --- Enhanced Custom Leading Icon with sharp colors ---
class EnhancedCustomIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const EnhancedCustomIcon({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12), // Slightly larger tap area/visual size
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        // Add a slight inner border/shadow for depth
        border: Border.all(color: backgroundColor.withOpacity(0.8), width: 0.5),
      ),
      child: Icon(icon, color: iconColor, size: 22),
    );
  }
}

// --- Main Profile Screen ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Note: Ensure 'assets/mahrama_profile.png' exists
    const String profilePicAsset =
        'image/150a3195-e006-4f11-903d-9dea9533b490.jpeg';

    // --- Custom Leading Widgets with definitive colors/icons ---

    // 1. Edit Profile (Using the actual profile picture)
    final Widget editProfileIcon = CircleAvatar(
      radius: 20,
      backgroundColor: primaryBlue.withOpacity(0.2),
      child: const CircleAvatar(
        radius: 19,
        backgroundImage: AssetImage(profilePicAsset),
        backgroundColor: Colors.white,
      ),
    );

    // 2. Notification (Deep Blue)
    final Widget notificationIcon = EnhancedCustomIcon(
      icon: Icons.notifications_active_outlined, // Changed icon for more detail
      backgroundColor: const Color(0xFFE3F2FD),
      iconColor: primaryBlue,
    );

    // 3. Payment Method (Warm Brown/Orange)
    final Widget paymentIcon = EnhancedCustomIcon(
      icon: Icons
          .account_balance_wallet_outlined, // Changed icon for a "wallet" feel
      backgroundColor: const Color(0xFFFFFBE0),
      iconColor: const Color(0xFFCC9900), // Rich gold/brown
    );

    // 4. Help & Support (Teal/Vibrant Green)
    final Widget helpIcon = EnhancedCustomIcon(
      icon: Icons.headset_mic_outlined,
      backgroundColor: const Color(0xFFE0FFF0),
      iconColor: const Color(0xFF00C853), // Vibrant Green
    );

    // 5. Logout (Neutral Grey)
    final Widget logoutIcon = EnhancedCustomIcon(
      icon: Icons.logout,
      backgroundColor: Colors.grey.shade100,
      iconColor: Colors.grey.shade600,
    );

    return Scaffold(
      backgroundColor: backgroundGrey,
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryBlue,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            // --- Profile Picture and Name (Larger and more centered) ---
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 52, // Even larger radius
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: const AssetImage(profilePicAsset),
                      backgroundColor: Colors.grey.shade300,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Mahrama',
                    style: TextStyle(
                      fontSize: 19, // Slightly larger name font
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 35,
            ), // Increased space for better visual break
            // --- List Items (Card-like structure) ---
            ProfileCardListItem(
              title: 'Edit Profile',
              leadingWidget: editProfileIcon,
              onTap: () {},
            ),
            ProfileCardListItem(
              title: 'Notification',
              leadingWidget: notificationIcon,
              onTap: () {},
            ),
            ProfileCardListItem(
              title: 'Payment method',
              leadingWidget: paymentIcon,
              arrowColor: const Color(0xFFCC9900),
              onTap: () {},
            ),
            ProfileCardListItem(
              title: 'Help & support',
              leadingWidget: helpIcon,
              arrowColor: const Color(0xFF00C853),
              onTap: () {},
            ),

            // Logout item
            ProfileCardListItem(
              title: 'Logout',
              leadingWidget: logoutIcon,
              isLogout: true,
              onTap: () {},
            ),

            const SizedBox(height: 25),

            // --- Change Mode Section ---
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  const Icon(
                    Icons.compare_arrows_outlined,
                    color: Colors.black54,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Change Profile to selling mode',
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Change Mode Button
            Container(
              width: double.infinity,
              height: 55,
              decoration: BoxDecoration(
                border: Border.all(color: primaryBlue, width: 1.5),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: TextButton.icon(
                onPressed: () {},
                icon: const CircleAvatar(
                  radius: 12,
                  backgroundImage: AssetImage(profilePicAsset),
                  backgroundColor: backgroundGrey,
                ),
                label: const Text(
                  'Mahrama',
                  style: TextStyle(
                    color: primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(
                0.15,
              ), // Stronger shadow for the bar
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: primaryBlue,
          unselectedItemColor: Colors.grey.shade500,
          backgroundColor: Colors.white,
          showUnselectedLabels: true,
          currentIndex: 3,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: 'City',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              label: 'Order',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

// --- Run the App ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}
