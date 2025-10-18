import 'package:flutter/material.dart';

void main() {
  runApp(const NotificationSettingsApp());
}

class NotificationSettingsApp extends StatelessWidget {
  const NotificationSettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotificationScreen(),
    );
  }
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // حالات أزرار التبديل الافتراضية كما في الصورة
  bool _generalNotification = true;
  bool _sound = false;
  bool _vibrate = true;
  bool _newService = false;
  bool _payment = true;

  // ويدجت مُساعد لإنشاء عنصر الإشعار مع زر التبديل
  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    // تجميع العنصر في Card لإضافة شكل الخلفية البيضاء والحافة
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        contentPadding: const EdgeInsets.only(left: 16.0, right: 8.0),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.blue.shade700,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: Colors.grey.shade300,
        ),
        onTap: () {
          // يمكن تبديل الحالة عند الضغط على أي مكان في الصف
          onChanged(!value);
        },
      ),
    );
  }

  // دالة لحفظ الإعدادات
  void _saveSettings() {
    print('Notification settings saved.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- شريط التطبيق (AppBar) ---
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // منطق العودة إلى الخلف
          },
        ),
        title: Text(
          'Notification',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade700,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      // --- جسم الصفحة (Body) ---
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                const SizedBox(height: 10),

                // 1. الإشعارات العامة
                _buildSwitchTile(
                  title: 'General notification',
                  value: _generalNotification,
                  onChanged: (bool newValue) {
                    setState(() {
                      _generalNotification = newValue;
                    });
                  },
                ),

                // 2. الصوت
                _buildSwitchTile(
                  title: 'Sound',
                  value: _sound,
                  onChanged: (bool newValue) {
                    setState(() {
                      _sound = newValue;
                    });
                  },
                ),

                // 3. الاهتزاز
                _buildSwitchTile(
                  title: 'Vibrate',
                  value: _vibrate,
                  onChanged: (bool newValue) {
                    setState(() {
                      _vibrate = newValue;
                    });
                  },
                ),

                // 4. خدمة جديدة
                _buildSwitchTile(
                  title: 'New Service',
                  value: _newService,
                  onChanged: (bool newValue) {
                    setState(() {
                      _newService = newValue;
                    });
                  },
                ),

                // 5. المدفوعات
                _buildSwitchTile(
                  title: 'Payment',
                  value: _payment,
                  onChanged: (bool newValue) {
                    setState(() {
                      _payment = newValue;
                    });
                  },
                ),
              ],
            ),
          ),

          // --- زر الحفظ (Save Button) ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _saveSettings,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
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
        ],
      ),
    );
  }
}
