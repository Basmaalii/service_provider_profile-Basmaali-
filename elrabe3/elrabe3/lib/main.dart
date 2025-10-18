import 'package:flutter/material.dart';

void main() {
  runApp(const VerificationApp());
}

class VerificationApp extends StatelessWidget {
  const VerificationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VerificationScreen(),
    );
  }
}

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  // ويدجت مُساعد لإنشاء عنصر طريقة التحقق
  Widget _buildVerificationMethodTile({
    required String title,
    required IconData icon,
    required String status,
    required Color statusColor,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue.shade700),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: Text(
          status,
          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
        ),
        onTap: () {
          // يمكن إضافة منطق عند الضغط هنا
          print('Tapped on $title');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- شريط التطبيق (AppBar) ---
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // منطق العودة إلى الخلف
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Verification',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        elevation: 0,
      ),

      // --- جسم الصفحة (Body) ---
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // عنوان "طرق التحقق"
          const Padding(
            padding: EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
            child: Text(
              'Verification methods',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          // قائمة طرق التحقق
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                // 1. البريد الإلكتروني (Email)
                _buildVerificationMethodTile(
                  title: 'Email',
                  icon: Icons.email_outlined,
                  status: 'Verified',
                  statusColor: Colors.grey.shade700,
                ),

                // 2. رقم الهاتف المحمول (Mobile number)
                _buildVerificationMethodTile(
                  title: 'Mobile number',
                  icon: Icons.phone_android_outlined,
                  status: 'Verified',
                  statusColor: Colors.grey.shade700,
                ),

                // 3. مصادقة Google الثنائية (Google 2FA)
                _buildVerificationMethodTile(
                  title: 'Google 2FA',
                  icon: Icons.lock_outline,
                  status: 'Verify',
                  statusColor: Colors.blue.shade700, // لون أزرق للإجراء
                ),
              ],
            ),
          ),

          // --- زر الحفظ (Save Button) ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity, // لجعل الزر يملأ العرض
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // منطق حفظ الإعدادات
                  print('Save button pressed');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700, // لون خلفية الزر
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          // مساحة سفلية إضافية للراحة إذا لزم الأمر
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
