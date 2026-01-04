
import 'package:flutter/material.dart';
import 'contact_model.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({Key? key}) : super(key: key);

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _selectedImage;
  TextEditingController? _activeController;
  bool _isShiftActive = false;


  final List<String> _imageOptions = [
    'assets/images/el-balf.jpg',
    'assets/images/leo_messi.jpg',
    'assets/images/messi.png',
    'assets/images/messi2.jpg',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveContact() {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final contact = Contact(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      imagePath: _selectedImage,
    );
    Navigator.pop(context, contact);
  }

  void _handleKeyPress(String key) {
    if (_activeController == null) return;

    setState(() {
      if (key == '⌫') {
        if (_activeController!.text.isNotEmpty) {
          _activeController!.text = _activeController!.text
              .substring(0, _activeController!.text.length - 1);
        }
      } else if (key == '↑') {
        _isShiftActive = !_isShiftActive;
      } else if (key == 'space') {
        _activeController!.text += ' ';
      } else if (key == '↵') {
        FocusScope.of(context).nextFocus();
      } else if (key == '?123' || key == 'ABC') {
        // Toggle between letters and numbers
      } else if (key == '@') {
        _activeController!.text += '@';
      } else if (key == '.') {
        _activeController!.text += '.';
      } else {
        String char = key;
        if (_isShiftActive && key.length == 1 && RegExp(r'[a-z]').hasMatch(key)) {
          char = key.toUpperCase();
          _isShiftActive = false;
        }
        _activeController!.text += char;
      }

      // Move cursor to end
      _activeController!.selection = TextSelection.fromPosition(
        TextPosition(offset: _activeController!.text.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF334155),
              Color(0xFF1e293b),
              Color(0xFF0f172a),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                   Image.asset("assets/images/route.png",width: 117,),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // Profile Image Selector
                        GestureDetector(
                          onTap: () => _showImagePicker(),
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              color: const Color(0xFF475569).withOpacity(0.4),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 2,
                              ),
                            ),
                            child: _selectedImage != null
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(
                                _selectedImage!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    Icons.add_a_photo,
                                    size: 60,
                                    color: Colors.white.withOpacity(0.6),
                                  );
                                },
                              ),
                            )
                                : Icon(
                              Icons.add_a_photo,
                              size: 60,
                              color: Colors.white.withOpacity(0.6),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // User Info Preview
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF475569).withOpacity(0.3),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'User Name',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _nameController.text.isEmpty
                                    ? 'example@example.com'
                                    : _nameController.text,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _phoneController.text.isEmpty
                                    ? '+20000000000'
                                    : _phoneController.text,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Input Fields
                        _buildTextField(
                          controller: _nameController,
                          hint: 'Enter User Name',
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _emailController,
                          hint: 'Enter User Email',
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _phoneController,
                          hint: 'Enter User Phone',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 24),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _saveContact,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFfbbf24),
                              foregroundColor: Colors.black87,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            child: const Text(
                              'Enter user',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),

              // Custom Keyboard
              if (_activeController != null)
                _buildCustomKeyboard(),
            ],
          ),
        ),
      ),
    );
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1e293b),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Profile Image',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _imageOptions.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedImage = _imageOptions[index];
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _selectedImage == _imageOptions[index]
                            ? const Color(0xFFfbbf24)
                            : Colors.transparent,
                        width: 3,
                      ),
                      color: const Color(0xFF475569),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9),
                      child: Image.asset(
                        _imageOptions[index],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            color: Colors.white54,
                            size: 40,
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeController = controller;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF475569).withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _activeController == controller
                ? const Color(0xFFfbbf24)
                : Colors.white.withOpacity(0.2),
            width: _activeController == controller ? 2 : 1,
          ),
        ),
        child: TextField(
          controller: controller,
          readOnly: true,
          style: const TextStyle(color: Colors.white),
          onTap: () {
            setState(() {
              _activeController = controller;
            });
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: 14,
            ),
            prefixIcon: Icon(
              icon,
              color: Colors.white.withOpacity(0.6),
              size: 20,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomKeyboard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1e293b),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.keyboard_hide, color: Colors.white54),
                  onPressed: () => setState(() => _activeController = null),
                ),
                Text(
                  'hossam.gomaa628',
                  style: TextStyle(
                    color: Colors.purple[300],
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),

          // Keyboard rows
          _buildKeyboardRow(['1', '2', '3', '4', '5', '6', '7', '8', '9', '0']),
          _buildKeyboardRow(['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p']),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildKeyboardRow(['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l']),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildKey('↑', isSpecial: true, width: 44),
              ...'zxcvbnm'.split('').map((k) => _buildKey(k)).toList(),
              _buildKey('⌫', isSpecial: true, width: 44),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildKey('?123', width: 60),
              _buildKey('@', width: 36),
              _buildKey('space', width: 140),
              _buildKey('.', width: 36),
              _buildKey('↵', isSpecial: true, width: 60),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeyboardRow(List<String> keys) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: keys.map((key) => _buildKey(key)).toList(),
      ),
    );
  }

  Widget _buildKey(String label, {bool isSpecial = false, double? width}) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Material(
        color: isSpecial
            ? const Color(0xFF334155)
            : _isShiftActive && label.length == 1 && RegExp(r'[a-z]').hasMatch(label)
            ? const Color(0xFF64748b)
            : const Color(0xFF475569),
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: () => _handleKeyPress(label),
          borderRadius: BorderRadius.circular(6),
          child: Container(
            width: width ?? 32,
            height: 40,
            alignment: Alignment.center,
            child: Text(
              label == 'space' ? ' ' : label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}