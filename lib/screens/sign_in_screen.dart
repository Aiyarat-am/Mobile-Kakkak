import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/app_background.dart';
import '../widgets/error_dialog_utils.dart';
import '../constant/my_constant.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool rememberMe = false;
  bool hidePassword = true;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Back button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha((0.04 * 255).round()),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.black.withAlpha((0.12 * 255).round()),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF1F2933),
                          size: 24,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Logo and App name
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: blueGradient,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha((0.3 * 255).round()),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.pets,
                        color: Colors.white,
                        size: 48,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Welcome text
                  Text(
                    'Hello,\nWelcome Back!',
                    style: headerStyle.copyWith(
                      fontSize: 32,
                      color: const Color(0xFF1F2933),
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Let\'s explore the amazing world of cats and find your perfect pet',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF4B5563),
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // Email field
                  _buildInputField(
                    icon: Icons.email_outlined,
                    hint: 'Email',
                    controller: _emailController,
                  ),

                  const SizedBox(height: 16),

                  // Password field
                  _buildInputField(
                    icon: Icons.lock_outlined,
                    hint: 'Password',
                    isPassword: true,
                    controller: _passwordController,
                  ),

                  const SizedBox(height: 16),

                  // Remember me & Forgot password
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() => rememberMe = !rememberMe);
                        },
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: rememberMe ? const Color(0xFF2C5364) : Colors.transparent,
                            border: Border.all(
                              color: Colors.black.withAlpha((0.25 * 255).round()),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: rememberMe
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Remember me',
                        style: TextStyle(
                          color: const Color(0xFF4B5563),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: const Color(0xFF1F2933),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Login button
                  GestureDetector(
                    onTap: _isLoading ? null : _login,
                    child: Container(
                      width: double.infinity,
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: blueGradient,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF3A7CA5).withAlpha((0.4 * 255).round()),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Center(
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Text(
                                'Login',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Divider
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: Colors.black.withAlpha((0.15 * 255).round()),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Or',
                          style: TextStyle(
                            color: const Color(0xFF4B5563),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: Colors.black.withAlpha((0.15 * 255).round()),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Social buttons
                  Row(
                    children: [
                      Expanded(
                        child: _buildSocialButton(FontAwesomeIcons.apple, 'Apple', const Color(0xFF111827)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildSocialButton(FontAwesomeIcons.google, 'Google', const Color(0xFFDB4437)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSocialButton(FontAwesomeIcons.facebookF, 'Facebook', const Color(0xFF1877F2)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildSocialButton(FontAwesomeIcons.github, 'GitHub', const Color(0xFF111827)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Sign up link
                  Center(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Don't have an account? ",
                            style: TextStyle(
                              color: const Color(0xFF4B5563),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: 'Register',
                            style: TextStyle(
                              color: const Color(0xFF1F2933),
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pushNamed(context, '/signup');
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required IconData icon,
    required String hint,
    bool isPassword = false,
    TextEditingController? controller,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? hidePassword : false,
      style: const TextStyle(
        color: Color(0xFF1F2933),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Color(0xFF6B7280), size: 20),
        suffixIcon: isPassword
            ? GestureDetector(
                onTap: () {
                  setState(() => hidePassword = !hidePassword);
                },
                child: Icon(
                  hidePassword ? Icons.visibility_off : Icons.visibility,
                  color: const Color(0xFF6B7280),
                  size: 20,
                ),
              )
            : null,
        hintText: hint,
        hintStyle: TextStyle(
          color: const Color(0xFF9CA3AF),
          fontSize: 14,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF2C5364), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String label, Color iconColor) {
    return GestureDetector(
      onTap: () {
        ErrorDialogUtils.showErrorDialog(
          context,
          title: 'Coming Soon',
          message: '$label login will be available soon!',
        );
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD1D5DB)),
        ),
        child: Center(
          child: FaIcon(
            icon,
            color: iconColor,
            size: 22,
          ),
        ),
      ),
    );
  }

  Future<void> _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Validation
    if (email.isEmpty) {
      ErrorDialogUtils.showErrorDialog(
        context,
        title: 'Email Required',
        message: 'Please enter your email address.',
      );
      return;
    }

    if (!email.contains('@')) {
      ErrorDialogUtils.showErrorDialog(
        context,
        title: 'Invalid Email',
        message: 'Please enter a valid email address.',
      );
      return;
    }

    if (password.isEmpty) {
      ErrorDialogUtils.showErrorDialog(
        context,
        title: 'Password Required',
        message: 'Please enter your password.',
      );
      return;
    }

    if (password.length < 6) {
      ErrorDialogUtils.showErrorDialog(
        context,
        title: 'Password Too Short',
        message: 'Password must be at least 6 characters long.',
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!mounted) return;

      ErrorDialogUtils.showSuccessDialog(
        context,
        title: 'Login Successful',
        message: 'Welcome back! You\'ve been logged in successfully.',
        onDismiss: () => Navigator.pushReplacementNamed(context, '/home'),
      );
    } on FirebaseAuthException catch (e) {
      String title = 'Login Failed';
      String message = 'An error occurred during login.';

      if (e.code == 'user-not-found') {
        title = 'Account Not Found';
        message = 'No account found with this email. Please create an account first.';
      } else if (e.code == 'wrong-password') {
        title = 'Wrong Password';
        message = 'The password you entered is incorrect. Please try again.';
      } else if (e.code == 'invalid-email') {
        title = 'Invalid Email';
        message = 'The email address is not valid. Please check and try again.';
      } else if (e.code == 'user-disabled') {
        title = 'Account Disabled';
        message = 'This account has been disabled. Please contact support.';
      } else if (e.code == 'too-many-requests') {
        title = 'Too Many Attempts';
        message = 'Too many login attempts. Please try again later.';
      }

      if (mounted) {
        ErrorDialogUtils.showErrorDialog(
          context,
          title: title,
          message: message,
        );
      }
    } catch (e) {
      if (mounted) {
        ErrorDialogUtils.showErrorDialog(
          context,
          title: 'Error',
          message: 'An unexpected error occurred. Please try again.',
          errorDetails: e.toString(),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
