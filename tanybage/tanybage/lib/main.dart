import 'package:flutter/material.dart';

// --- Widget for Custom Text Field (Reusable) ---
class CustomInputField extends StatelessWidget {
  final String label;
  final String initialValue;
  final bool readOnly;
  final Widget? suffixIcon;
  final bool isDate;
  final Widget? prefixWidget;
  final TextInputType keyboardType;

  const CustomInputField({
    Key? key,
    required this.label,
    required this.initialValue,
    this.readOnly = false,
    this.suffixIcon,
    this.isDate = false,
    this.prefixWidget,
    this.keyboardType = TextInputType.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ),
        TextFormField(
          initialValue: initialValue,
          readOnly: readOnly,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF1976D2), width: 2),
            ),
            suffixIcon: suffixIcon,
            prefixIcon: prefixWidget,
          ),
          onTap: isDate
              ? () async {
                  await showDatePicker(
                    context: context,
                    initialDate: DateTime(2006, 11, 28),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                }
              : null,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// --- Main Edit Profile Screen Widget ---

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  final Color primaryBlue = const Color(0xFF1976D2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Profile Image with Edit Button ---
              Center(
                child: Stack(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      // **********************************************
                      // تم تعديل مسار الصورة هنا لاستخدام مجلد 'assests' وصورة 'profile_pic.png'
                      // **********************************************
                      backgroundImage: AssetImage('assests/profile_pic.png'),
                      backgroundColor: Color(0xFFF7F7F7),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: primaryBlue,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // --- Form Fields ---
              const CustomInputField(label: 'Name', initialValue: 'Mahrama'),
              const CustomInputField(
                label: 'Email',
                initialValue: 'Mahrama@gmail.com',
                keyboardType: TextInputType.emailAddress,
              ),

              // --- Date of Birth Field ---
              const CustomInputField(
                label: 'Date of Birth',
                initialValue: '28/11/2006',
                readOnly: true,
                isDate: true,
                suffixIcon: Icon(
                  Icons.calendar_today_outlined,
                  color: Color(0xFF1976D2),
                ),
              ),

              // --- Country Dropdown Field ---
              const Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: Text(
                  'Country',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: 'Mexico',
                    items: <String>['Mexico', 'USA', 'Canada', 'Other'].map((
                      String value,
                    ) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(
                          value,
                          style: const TextStyle(fontSize: 16),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      // Logic to handle country change
                    },
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // --- Phone Number Field (FIXED) ---
              CustomInputField(
                label: 'Phone number',
                initialValue: '+92 3459864343',
                keyboardType: TextInputType.phone,
                prefixWidget: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.chat, color: Colors.green),
                      const SizedBox(width: 5),
                      const Text(
                        'v',
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.black54,
                        size: 16,
                      ),
                      Container(
                        width: 1,
                        height: 20,
                        color: Colors.grey.shade300,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ],
                  ),
                ),
              ),

              // --- Address Field ---
              const CustomInputField(
                label: 'Address',
                initialValue: 'Tijuana, Baja California',
              ),

              const SizedBox(height: 30),

              // --- Save Button ---
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Logic for saving the profile
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 5,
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
            ],
          ),
        ),
      ),
    );
  }
}

// --- Placeholder for main function to run the app ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EditProfileScreen(),
    );
  }
}
