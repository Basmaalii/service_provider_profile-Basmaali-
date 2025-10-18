import 'package:flutter/material.dart';

// Definining the specific colors used in the design
const Color primaryBlue = Color(0xFF1976D2); 
const Color darkGreenShield = Color(0xFF9CCC65); // Color of the shield in the image
const Color lightYellowLock = Color(0xFFFFEB3B); // Color of the lock in the image
const Color primaryTextColor = Color(0xFF212121); 
const Color secondaryTextColor = Color(0xFF424242);

// --- Custom Widget for the 3D-Style Shield Icon ---
class UpgradeShieldIcon extends StatelessWidget {
  const UpgradeShieldIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // We use a Stack to layer the shield and the rotating line effects,
    // mimicking the 3D depth and glow from the original image.
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Outer Rotating Circle Effect (Simulated using a simple gradient circle)
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.lightGreen.shade200, 
                width: 3,
              ),
              // Optional: Add an AnimatedContainer for a subtle rotating animation in a real app
            ),
          ),

          // 2. The Main Shield with Lock
          Container(
            width: 100,
            height: 120,
            decoration: BoxDecoration(
              color: darkGreenShield,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: darkGreenShield.withOpacity(0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              // The Lock Icon
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: lightYellowLock,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.lock,
                  color: primaryTextColor,
                  size: 35,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Main Upgrade Screen Widget ---
class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({super.key});

  // قائمة بميزات الترقية
  final List<String> _upgradeFeatures = const [
    'Access to three Services',
    'Featured Listings',
    'Gallery Showcase',
    'Extended Service Area',
    'Premium Badge',
  ];

  // ويدجت مُساعد لإنشاء عنصر الميزة (مع تنسيق أفضل)
  Widget _buildFeatureTile(String feature, BuildContext context) {
    return Column(
      children: [
        ListTile(
          // Checkmark color to match the design (a slightly darker blue)
          leading: Icon(Icons.check, color: primaryBlue.withOpacity(0.9), size: 28),
          title: Text(
            feature,
            style: const TextStyle(fontSize: 16, color: secondaryTextColor),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
          minLeadingWidth: 20, // Reduced space to the left of the checkmark
        ),
        // خط فاصل رفيع بين العناصر
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Divider(height: 1, thickness: 1, color: Colors.grey.shade200),
        ),
      ],
    );
  }
  
  // دالة لتفعيل زر الترقية (Activated Functionality)
  void _handleUpgradePress(BuildContext context) {
    // Show a confirmation message (SnackBar) instead of just printing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Initiating upgrade process... (Payment simulation)', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green.shade600,
        duration: const Duration(seconds: 2),
      ),
    );
    // Here you would navigate to a payment screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // --- شريط التطبيق (AppBar) ---
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop(); // Go back (if applicable)
          },
        ),
        title: const Text(
          'Upgrade',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      // --- جسم الصفحة (Body) ---
      body: Column(
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  // 1. الأيقونة الكبيرة المُحسنة
                  const UpgradeShieldIcon(),

                  const SizedBox(height: 35),

                  // 2. نص الترقية
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.0),
                    child: Text(
                      'Upgrade to get full access to',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20, // Slightly larger for emphasis
                        fontWeight: FontWeight.bold,
                        color: primaryTextColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 3. قائمة المزايا (ListTile)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200, width: 1),
                    ),
                    child: Column(
                      children: [
                        // Mapping features to the custom tile widget
                        ..._upgradeFeatures.map((feature) => _buildFeatureTile(feature, context)).toList(),
                        // Remove the bottom divider if present
                        if (_upgradeFeatures.isNotEmpty) const SizedBox(height: 8), 
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // --- زر الترقية (Upgrade Button) - مُفعَّل ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => _handleUpgradePress(context), // Activated!
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0), // More rounded corners
                  ),
                  elevation: 5, // Subtle shadow for a lift
                ),
                child: const Text(
                  'Upgrade',
                  style: TextStyle(
                    fontSize: 20, // Larger, bolder text
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- App Entry Point ---
void main() {
  runApp(const UpgradeApp());
}

class UpgradeApp extends StatelessWidget {
  const UpgradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UpgradeScreen(),
    );
  }
}
