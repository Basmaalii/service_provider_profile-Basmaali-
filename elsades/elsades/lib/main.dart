import 'package:flutter/material.dart';

void main() {
  runApp(const AddNewCardApp());
}

class AddNewCardApp extends StatelessWidget {
  const AddNewCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AddNewCardScreen(),
    );
  }
}

class AddNewCardScreen extends StatefulWidget {
  const AddNewCardScreen({super.key});

  @override
  State<AddNewCardScreen> createState() => _AddNewCardScreenState();
}

class _AddNewCardScreenState extends State<AddNewCardScreen> {
  String? _selectedCardType = 'Credit card'; // القيمة الافتراضية

  // قائمة بأنواع البطاقات
  final List<String> _cardTypes = [
    'Credit card',
    'Debit card',
    'Visa',
    'Mastercard',
  ];

  // ويدجت مُساعد لإنشاء حقل نصي قياسي
  Widget _buildTextField({
    required String labelText,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
      ),
    );
  }

  // ويدجت مُساعد لإنشاء تسمية الحقل (Label)
  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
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
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Add new card',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      // --- جسم الصفحة (Body) ---
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: <Widget>[
                  // عنوان "Select your payment method"
                  const Padding(
                    padding: EdgeInsets.only(top: 10.0, bottom: 8.0),
                    child: Text(
                      'Select your payment method',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  // --- 1. نوع البطاقة (Card) ---
                  _buildFieldLabel('Card'),
                  DropdownButtonFormField<String>(
                    value: _selectedCardType,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: Colors.grey.shade400),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: Colors.grey.shade400),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(
                          color: Colors.blue.shade700,
                          width: 2,
                        ),
                      ),
                    ),
                    items: _cardTypes.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedCardType = newValue;
                      });
                    },
                  ),

                  // --- 2. رقم البطاقة (Card number) ---
                  _buildFieldLabel('Card number'),
                  _buildTextField(
                    labelText: 'Enter 14 digit number',
                    hintText: '',
                    keyboardType: TextInputType.number,
                  ),

                  // --- 3. اسم حامل البطاقة (Card holder name) ---
                  _buildFieldLabel('Card holder name'),
                  _buildTextField(labelText: 'Enter name', hintText: ''),

                  // --- 4. تاريخ الانتهاء و CVV (في صف واحد) ---
                  _buildFieldLabel('Card expiry date'),
                  Row(
                    children: <Widget>[
                      // حقل تاريخ الانتهاء
                      Expanded(
                        child: _buildTextField(
                          labelText: 'DD/MM/YYYY',
                          hintText: '',
                          keyboardType: TextInputType.datetime,
                        ),
                      ),
                      const SizedBox(width: 16), // مسافة بين الحقلين
                      // حقل CVV
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(
                              'CVV',
                            ), // تسمية CVV في التصميم الأصلي كانت بجانبها، ولكن تم تعديلها هنا للوضوح
                            _buildTextField(
                              labelText: '0000',
                              hintText: '',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // مسافة سفلية قبل الزر
                  const SizedBox(height: 30),
                ],
              ),
            ),

            // --- زر الحفظ (Save Button) ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  print('Save new card pressed');
                },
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
            // مساحة سفلية إضافية للراحة
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
