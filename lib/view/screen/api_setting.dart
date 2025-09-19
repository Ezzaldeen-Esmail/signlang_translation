import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signlang_translation/core/constant/color.dart';

class ApiSettingsPage extends StatefulWidget {
  const ApiSettingsPage({Key? key}) : super(key: key);

  @override
  State<ApiSettingsPage> createState() => _ApiSettingsPageState();
}

class _ApiSettingsPageState extends State<ApiSettingsPage> {
  final TextEditingController _apiController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadSavedApi();
  }

  // Load saved API endpoint from shared preferences
  Future<void> _loadSavedApi() async {
    setState(() {
      _isLoading = true;
    });
    
    final prefs = await SharedPreferences.getInstance();
    final savedApi = prefs.getString('api_endpoint') ?? '';
    
    setState(() {
      _apiController.text = savedApi;
      _isLoading = false;
    });
  }

  // Save API endpoint to shared preferences
  Future<void> _saveApi() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('api_endpoint', _apiController.text.trim());
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم حفظ الإعدادات بنجاح'),
          backgroundColor: Colors.green,
        ),
      );

      setState(() {
        _isLoading = false;
      });
    }
  }

  // Validate URL format
  String? _validateApiUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'يرجى إدخال رابط السرفر';
    }
    
    final urlPattern = r'^(http|https):\/\/[a-zA-Z0-9\-\.]+\.[a-zA-Z]{2,}(\/\S*)?$';
    final regex = RegExp(urlPattern);
    
    if (!regex.hasMatch(value)) {
      return 'يرجى إدخال رابط صحيح';
    }
    
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'إعدادات الاتصال بالسرفر',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: AppColor.mainColor,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: _isLoading
            ? Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        'رابط السرفر',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColor.mainColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      
                      // API Endpoint Text Field
                      TextFormField(
                        controller: _apiController,
                        decoration: InputDecoration(
                          hintText: 'https://example.com/api',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                          prefixIcon: Icon(Icons.link, color: Colors.blue),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        keyboardType: TextInputType.url,
                        validator: _validateApiUrl,
                        textDirection: TextDirection.ltr, // For URL direction
                      ),
                      SizedBox(height: 20),
                      
                      // Save Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _saveApi,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:AppColor.mainColor,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'حفظ الإعدادات',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      
                      // Example URLs
                      Text(
                        'أمثلة على الروابط الصحيحة:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '• https://api.example.com\n'
                        '• http://192.168.1.100:5000/api\n'
                        '• https://my-server.com/endpoint',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                        textDirection: TextDirection.ltr,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  @override
  void dispose() {
    _apiController.dispose();
    super.dispose();
  }
}