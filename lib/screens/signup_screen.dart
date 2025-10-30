import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For Haptic Feedback
import 'success_screen.dart';
import '../widgets/progress_tracker.dart';
import '../widgets/password_strength_meter.dart';
import '../widgets/avatar_picker.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();


  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isLoading = false;

  // New state variables for challenges
  final int _totalFields = 4;
  int _completedFields = 0;
  String _selectedAvatar = '👤'; // Default avatar
  double _passwordStrength = 0;
  final List<String> _avatars = ['👤', '🦸', '🧙', '🚀', '🤖'];

  @override
  void initState() {
    super.initState();
    // Add listeners to track field completion
    _nameController.addListener(_updateProgress);
    _emailController.addListener(_updateProgress);
    _dobController.addListener(_updateProgress);
    _passwordController.addListener(_updateProgress);
    _passwordController.addListener(_updatePasswordStrength);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _updateProgress() {
    int completed = 0;
    if (_nameController.text.isNotEmpty) completed++;
    if (_emailController.text.isNotEmpty) completed++;
    if (_dobController.text.isNotEmpty) completed++;
    if (_passwordController.text.isNotEmpty) completed++;

    if (completed != _completedFields) {
      setState(() {
        _completedFields = completed;
      });
    }
  }

  void _updatePasswordStrength() {
    String password = _passwordController.text;
    double strength = 0;

    if (password.isEmpty) {
      strength = 0;
    } else if (password.length < 6) {
      strength = 0.25;
    } else {
      strength = 0.5;
      if (password.contains(RegExp(r'[A-Z]'))) strength += 0.1;
      if (password.contains(RegExp(r'[0-9]'))) strength += 0.2;
      if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength += 0.2;
    }
    setState(() {
      _passwordStrength = strength;
    });
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // All fields are valid, process achievements
      List<String> badges = [];

      // 1. Profile Completer
      badges.add("Profile Completer");

      // 2. Strong Password Master
      if (_passwordStrength >= 0.8) {
        badges.add("Strong Password Master");
      }

      // 3. The Early Bird Special
      if (DateTime.now().hour < 12) {
        badges.add("Early Bird Special");
      }

      // Show loading and navigate
      setState(() {
        _isLoading = true;
      });
      // Bonus: Haptic feedback on success
      HapticFeedback.heavyImpact();

      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SuccessScreen(
              userName: _nameController.text,
              avatar: _selectedAvatar,
              badges: badges,
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up Adventure'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProgressTracker(
              completedFields: _completedFields,
              totalFields: _totalFields,
            ),
            const SizedBox(height: 16),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full name',
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}")
                          .hasMatch(value)) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _dobController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Date of birth',
                      prefixIcon: const Icon(Icons.calendar_today),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.event),
                        onPressed: _selectDate,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please select your date of birth';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(_isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 8),
                  PasswordStrengthMeter(strength: _passwordStrength),
                  const SizedBox(height: 16),

                  AvatarPicker(
                    avatars: _avatars,
                    selectedAvatar: _selectedAvatar,
                    onSelect: (a) => setState(() => _selectedAvatar = a),
                  ),

                  const SizedBox(height: 18),

                  _isLoading
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Create Account'),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}