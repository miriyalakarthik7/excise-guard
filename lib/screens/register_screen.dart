import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:excise_guard/widgets/app_logo.dart';
import 'package:excise_guard/widgets/custom_text_field.dart';
import 'package:excise_guard/theme/app_theme.dart';
import 'package:excise_guard/services/firebase_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseService _firebaseService = FirebaseService();
  bool _isLoading = false;

  void _register() async {
    if (_nameController.text.isEmpty ||
        _mobileController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      await _firebaseService.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        name: _nameController.text.trim(),
        phone: _mobileController.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration successful!')),
        );
        Navigator.pop(context); // Back to Login
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 48),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                    children: [
                      TextSpan(text: l10n.welcome('to Excise ')
                          .replaceAll('!', '')
                          .replaceAll('సుస్వాగతం ', 'స్వాగతం ')),
                      TextSpan(
                        text: 'Guard',
                        style: const TextStyle(color: AppTheme.primaryGreen),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const AppLogo(size: 100),
                const SizedBox(height: 48),
                CustomTextField(
                  label: l10n.fullName,
                  controller: _nameController,
                  autofillHints: const [AutofillHints.name],
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: l10n.mobileNumber,
                  controller: _mobileController,
                  autofillHints: const [AutofillHints.telephoneNumber],
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: l10n.email,
                  controller: _emailController,
                  autofillHints: const [AutofillHints.email],
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: l10n.password,
                  isPassword: true,
                  controller: _passwordController,
                  autofillHints: const [AutofillHints.newPassword],
                ),
                const SizedBox(height: 64),
                _isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _register,
                        child: Text(l10n.createAccount),
                      ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
