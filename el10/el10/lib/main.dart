import 'package:flutter/material.dart';

// --- Global Theme Colors ---
const Color mainBlue = Color(0xFF1565C0); 
const Color lightBlueBackground = Color(0xFFE3F2FD); 
const Color primaryTextColor = Color(0xFF212121);
const Color secondaryTextColor = Color(0xFF616161);
const Color redAccent = Color(0xFFE53935);
const Color lightPurple = Color(0xFFE0E0FF); // لون خلفية صورة الملف الشخصي التقريبي

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData(
        primaryColor: mainBlue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const ProfileScreen(),
    );
  }
}

// --- ويدجت محاكاة أيقونة الخروج (Logout Icon Simulation) ---
class LogoutIcon extends StatelessWidget {
  const LogoutIcon({super.key});

  @override
  Widget build(BuildContext context) {
    // محاكاة أيقونة الباب الأزرق والشخص الخارج (مطابق لصورة الـ Dialog)
    return SizedBox(
      height: 120,
      width: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // الباب الأزرق
          Container(
            width: 50,
            height: 80,
            decoration: BoxDecoration(
              color: mainBlue,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          // الشخص الخارج/الصاعد (محاكاة بسيطة)
          Positioned(
            right: 20,
            bottom: 30,
            child: Container(
              width: 30,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey.shade700,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          // محاكاة حركة الساقين (لإعطاء إيحاء الرسم التوضيحي)
           Positioned(
            right: 18,
            bottom: 30,
            child: Icon(Icons.person, color: Colors.white, size: 30),
          ),
          // درج (محاكاة بسيطة)
          Positioned(
            bottom: 20,
            right: 10,
            child: Container(
              width: 50,
              height: 5,
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}

// --- ويدجت النافذة المنبثقة لتسجيل الخروج (Logout Dialog) ---
class LogoutConfirmationDialog extends StatelessWidget {
  const LogoutConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), // زوايا أكثر استدارة
      contentPadding: const EdgeInsets.only(top: 25, bottom: 15),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // الأيقونة المُحاكية الجديدة
            const LogoutIcon(),

            const SizedBox(height: 15),

            // العنوان (Logout)
            const Text(
              'Logout',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryTextColor),
            ),

            const SizedBox(height: 8),

            // نص التأكيد
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Are you sure to logout?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: secondaryTextColor),
              ),
            ),

            const SizedBox(height: 25),

            // زر تسجيل الخروج
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // منطق تسجيل الخروج
                    Navigator.of(context).pop(true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0), // زوايا أكثر استدارة
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // زر الإلغاء
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                'Cancel',
                style: TextStyle(fontSize: 16, color: secondaryTextColor.withOpacity(0.8)),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

// --- ويدجت شريط المعلومات والإحصائيات ---
class ProfileStatsCard extends StatelessWidget {
  const ProfileStatsCard({super.key});

  // ويدجت مخصص للشارة الخضراء (مطابق للصورة)
  Widget _buildCompletedStat(String value, String label) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // أيقونة المهام الأساسية
            const Icon(Icons.assignment_outlined, color: Colors.green, size: 24),
            // الشارة الدائرية الخضراء
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(1),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_circle, color: Colors.green.shade700, size: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: primaryTextColor),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildStatItem(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: primaryTextColor),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem(
              '\$343',
              'Earnings',
              Icons.paid_outlined, 
              Colors.green.shade600,
            ),
            _buildStatItem(
              '2 Orders',
              'Active',
              Icons.work_outline, 
              Colors.orange.shade600,
            ),
            _buildCompletedStat( 
              '56 Orders',
              'Completed',
            ),
          ],
        ),
      ),
    );
  }
}

// --- ويدجت لإنشاء أيقونات مُحاكية للتصميم (الرسوم المتحركة) ---
Widget buildCustomIcon(IconData icon, Color color) {
  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(icon, color: color, size: 24),
  );
}

// --- ويدجت مخصص لقائمة الخيارات (List Tile) ---
class CustomProfileTile extends StatelessWidget {
  final String title;
  final Widget leadingIcon; 
  final VoidCallback onTap;
  final bool isLogout;

  const CustomProfileTile({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
          color: Colors.white, 
          child: Row(
            children: [
              leadingIcon,
              const SizedBox(width: 15),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: isLogout ? redAccent : primaryTextColor,
                ),
              ),
              const Spacer(),
              if (!isLogout)
                const Icon(Icons.arrow_forward_ios, color: secondaryTextColor, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// --- شاشة الملف الشخصي الرئيسية ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // ويدجت لرأس قائمة الخيارات
  Widget _buildListHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 25.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: primaryTextColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // محاكاة سريعة لصورة الملف الشخصي في التصميم
    final Widget profileImage = Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: lightPurple, // خلفية أرجوانية فاتحة
      ),
      child: const Center(
        child: Icon(Icons.person, color: Colors.white, size: 40) // محاكاة لظل الشخص
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      // --- شريط التطبيق (AppBar) ---
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryTextColor, fontSize: 24),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),

      // --- جسم الصفحة (Body) ---
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. قسم الملف الشخصي
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // صورة الملف الشخصي
                  profileImage,
                  const SizedBox(width: 15),
                  // الاسم والتصنيف
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mahrama',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Electrician',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: mainBlue,
                            size: 16,
                          ),
                          const Text(
                            '3.9',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: primaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 2. بطاقة الإحصائيات
            const ProfileStatsCard(),

            // 3. قائمة خيارات الملف الشخصي
            _buildListHeader('Profile information'),
            CustomProfileTile(
              title: 'Edit Profile',
              leadingIcon: buildCustomIcon(
                Icons.edit_outlined, 
                Colors.blue.shade400,
              ),
              onTap: () => print('Edit Profile tapped'),
            ),
            CustomProfileTile(
              title: 'Profession',
              leadingIcon: buildCustomIcon(
                Icons.badge_outlined, 
                Colors.red.shade400,
              ),
              onTap: () => print('Profession tapped'),
            ),
            CustomProfileTile(
              title: 'Verification',
              leadingIcon: buildCustomIcon(
                Icons.fact_check_outlined, 
                Colors.purple.shade400,
              ),
              onTap: () => print('Verification tapped'),
            ),

            // 4. قائمة الاشتراك والدفع
            _buildListHeader('Subscription & payments'),
            CustomProfileTile(
              title: 'Payment method',
              leadingIcon: buildCustomIcon(
                Icons.credit_card_outlined, 
                Colors.orange.shade400,
              ),
              onTap: () => print('Payment method tapped'),
            ),
             // --- إضافة خيار Upgrade (جديد) ---
            CustomProfileTile(
              title: 'Upgrade',
              leadingIcon: buildCustomIcon(
                Icons.workspace_premium_outlined, // أيقونة لـ Upgrade
                redAccent, // استخدام اللون الأحمر كما في التصميم
              ),
              onTap: () => print('Upgrade tapped'),
            ),
            
            // 5. قائمة التفضيلات العامة
            _buildListHeader('General Preferences'),
            CustomProfileTile(
              title: 'Notification',
              leadingIcon: buildCustomIcon(
                Icons.notifications_active_outlined, 
                Colors.blue.shade700,
              ),
              onTap: () => print('Notification tapped'),
            ),
            CustomProfileTile(
              title: 'Help & support',
              leadingIcon: buildCustomIcon(
                Icons.help_center_outlined, 
                Colors.orange.shade700,
              ),
              onTap: () => print('Help & support tapped'),
            ),
            
            // زر تسجيل الخروج
            CustomProfileTile(
              title: 'Logout',
              isLogout: true,
              leadingIcon: buildCustomIcon(
                Icons.logout, 
                Colors.red.shade700,
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return const LogoutConfirmationDialog();
                  },
                );
              },
            ),

            // 6. قسم تبديل الوضع
            _buildListHeader('Change Profile to buying mode'),
            
            // زر تبديل الوضع (Button-like design)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: mainBlue, width: 2), // إطار أزرق قوي
                ),
                child: Row(
                  children: [
                    Icon(Icons.person_pin_circle_outlined, color: mainBlue),
                    const SizedBox(width: 10),
                    const Text(
                      'Mahrama', 
                      style: TextStyle(fontWeight: FontWeight.bold, color: mainBlue, fontSize: 16),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: mainBlue,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // --- شريط التنقل السفلي (Bottom Navigation Bar) ---
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: mainBlue,
        unselectedItemColor: secondaryTextColor.withOpacity(0.6),
        currentIndex: 3, 
        showUnselectedLabels: true,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          const BottomNavigationBarItem(
            icon: Icon(Icons.location_city_outlined),
            label: 'City',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.assignment_outlined), label: 'Order'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: mainBlue), 
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          print('Tapped item $index');
        },
      ),
    );
  }
}
