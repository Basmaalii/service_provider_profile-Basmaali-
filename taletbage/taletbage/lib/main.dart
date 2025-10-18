import 'package:flutter/material.dart';

// Definining the specific colors
const Color primaryBlue = Color(0xFF1976D2); // Main blue color for accents and links
const Color borderGrey = Color(0xFFCCCCCC); // Light grey border color
const Color labelGrey = Color(0xFF616161); // Darker grey for labels

// --- Reusable Widget: Custom Text Field ---
// Now uses a custom onTap handler for special fields (like Time/Date pickers)
class CustomProfessionField extends StatelessWidget {
  final String label;
  final String initialValue;
  final bool readOnly;
  final int maxLines;
  final bool hideLabel;
  final VoidCallback? onTap; // Added custom onTap handler

  const CustomProfessionField({
    Key? key,
    required this.label,
    required this.initialValue,
    this.readOnly = false,
    this.maxLines = 1,
    this.hideLabel = false,
    this.onTap, // Receive the tap function
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        if (!hideLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: labelGrey),
            ),
          ),
        
        // Input Field
        TextFormField(
          initialValue: initialValue,
          readOnly: readOnly,
          maxLines: maxLines,
          onTap: onTap, // Pass the custom function to TextFormField's onTap
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              vertical: maxLines > 1 ? 15 : 12,
              horizontal: 15,
            ),
            fillColor: Colors.white,
            filled: true,
            
            // Border definitions
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: borderGrey, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: borderGrey, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: primaryBlue, width: 1.5),
            ),
          ),
        ),
        
        const SizedBox(height: 25), 
      ],
    );
  }
}

// --- Reusable Widget for File Upload Items ---
class FileUploadItem extends StatelessWidget {
  final String label;
  final String fileName;
  final VoidCallback onUpload;

  const FileUploadItem({
    Key? key,
    required this.label,
    required this.fileName,
    required this.onUpload,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6.0),
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: labelGrey),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: borderGrey, width: 1),
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Display the current file name
              Expanded(
                child: Text(
                  fileName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              // Change Button (Activated)
              GestureDetector(
                onTap: onUpload, // The activated function
                child: const Text(
                  'Change',
                  style: TextStyle(
                    fontSize: 16,
                    color: primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25), 
      ],
    );
  }
}

// --- Main Profession Screen Widget (Now Stateful) ---
class ProfessionScreen extends StatefulWidget {
  const ProfessionScreen({Key? key}) : super(key: key);

  @override
  State<ProfessionScreen> createState() => _ProfessionScreenState();
}

class _ProfessionScreenState extends State<ProfessionScreen> {
  // State variables for interactive fields
  TimeOfDay _fromTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _toTime = const TimeOfDay(hour: 22, minute: 0); // 10:00 PM

  String _licenseFileName = 'License.pdf';
  String _certificateFileName = 'Certificate.pdf';

  // Helper to format TimeOfDay to 12-hour string (e.g., 9:00 AM)
  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    // You would typically use intl package for locale-specific formatting
    final hours = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minutes = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hours:$minutes $period';
  }

  // Function to show time picker and update state (Activated Functionality)
  Future<void> _selectTime(BuildContext context, bool isStartTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStartTime ? _fromTime : _toTime,
      builder: (context, child) {
        // Custom theme for the picker
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: primaryBlue,
            colorScheme: const ColorScheme.light(primary: primaryBlue),
            buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartTime) {
          _fromTime = picked;
        } else {
          _toTime = picked;
        }
      });
    }
  }

  // Function to simulate file upload (Activated Functionality)
  void _handleFileUpload(String fileType) {
    final newFileName = 'Document_${DateTime.now().millisecond}.pdf';
    
    // Simulate file name update
    setState(() {
      if (fileType == 'license') {
        _licenseFileName = newFileName;
      } else if (fileType == 'certificate') {
        _certificateFileName = newFileName;
      }
    });

    // Show feedback to the user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('File updated successfully: $newFileName')),
    );
  }
  
  // Function for the Save button
  void _handleSave() {
    // In a real application, you would collect form data and send it to an API.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profession details saved successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Profession',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Service Name (Normal Text Field)
              const CustomProfessionField(
                label: 'Service name',
                initialValue: 'Cleaner',
              ),

              // 2. Expert in (Multi-line Text Field)
              const CustomProfessionField(
                label: 'Expert in',
                initialValue: 'Home clean, lawn clean, Washing',
                maxLines: 2,
              ),
              
              // 3. Service Timing (Split Row with Activated Time Pickers)
              const Padding(
                padding: EdgeInsets.only(bottom: 6.0),
                child: Text(
                  'Service Timing',
                  style: TextStyle(fontSize: 14, color: labelGrey),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // From Time (Tapped to show picker)
                  Expanded(
                    child: CustomProfessionField(
                      label: 'From',
                      initialValue: _formatTime(_fromTime), // Dynamic value
                      readOnly: true,
                      hideLabel: true, 
                      onTap: () => _selectTime(context, true), // Activated!
                    ),
                  ),
                  const SizedBox(width: 15),

                  // To Time (Tapped to show picker)
                  Expanded(
                    child: CustomProfessionField(
                      label: 'TO',
                      initialValue: _formatTime(_toTime), // Dynamic value
                      readOnly: true,
                      hideLabel: true,
                      onTap: () => _selectTime(context, false), // Activated!
                    ),
                  ),
                ],
              ),
              
              // 4. Experience in years (Header)
              const CustomProfessionField(
                label: 'Experience in years',
                initialValue: '',
              ),
              
              // 4. Experience in years (Split Row content - kept static for simplicity)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // '4' Input Field (Can be turned into a dropdown/TextFormField later)
                  Expanded(
                    flex: 1, 
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: borderGrey, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        '4',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),

                  // 'years' Box
                  Expanded(
                    flex: 2, 
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: borderGrey, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'years',
                        style: TextStyle(fontSize: 16, color: Colors.black54, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25), 

              // 5. Service Area
              const CustomProfessionField(
                label: 'Service Area',
                initialValue: 'Tijuana, Baja California',
              ),

              // 6. Upload Services License (Activated File Change)
              FileUploadItem(
                label: 'Upload your services license',
                fileName: _licenseFileName, // Dynamic file name
                onUpload: () => _handleFileUpload('license'), // Activated!
              ),

              // 7. Upload Certification (Activated File Change)
              FileUploadItem(
                label: 'Upload your Certification',
                fileName: _certificateFileName, // Dynamic file name
                onUpload: () => _handleFileUpload('certificate'), // Activated!
              ),

              const SizedBox(height: 5),

              // 8. Save Button (Activated)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _handleSave, // Activated!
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// --- App Entry Point ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfessionScreen(),
    );
  }
}
