import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Mock login process
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: const Color(0xFFE64E36),
              content: Row(
                children: const [
                  Icon(Icons.check_circle_outline, color: Colors.white),
                  SizedBox(width: 12),
                  Text(
                    'Welcome back to vidi!',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              margin: const EdgeInsets.all(16),
            ),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Exact colors extracted from the user's mockup image
    const Color brandDarkBgTop = Color(0xFF1E1714); // Warm dark brown top gradient
    const Color brandDarkBgBottom = Color(0xFF0F0B09); // Near-black bottom gradient
    const Color brandInputBg = Color(0xFF1C1715);   // Lighter dark brown for text inputs
    const Color brandRed = Color(0xFFE64E36);       // Vermilion brand red
    const Color brandCream = Color(0xFFEBE5DC);     // Off-white/cream text
    const Color brandMuted = Color(0xFF8E8377);     // Muted greyish brown for secondary text
    const Color brandBorder = Color(0xFF2E2521);    // Subtle input/button border

    return Scaffold(
      backgroundColor: brandDarkBgBottom,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              brandDarkBgTop,
              brandDarkBgBottom,
            ],
            stops: [0.0, 0.6],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 390),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 50),
                    
                    // Brand Logo - "vidi" with red first 'i'
                    Center(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 38,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1.0,
                          ),
                          children: [
                            TextSpan(
                              text: 'v',
                              style: TextStyle(color: brandCream),
                            ),
                            TextSpan(
                              text: 'i',
                              style: TextStyle(color: brandRed),
                            ),
                            TextSpan(
                              text: 'd',
                              style: TextStyle(color: brandCream),
                            ),
                            TextSpan(
                              text: 'i',
                              style: TextStyle(color: brandCream),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    
                    // Tagline
                    const Center(
                      child: Text(
                        'Read at the speed of sight',
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 13,
                          color: brandMuted,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Welcome Text headers
                    const Text(
                      'Welcome back.',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: brandCream,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Sign in to your library.',
                      style: TextStyle(
                        fontSize: 15,
                        color: brandMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 36),

                    // Log In Form
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // EMAIL Label
                          const Text(
                            'EMAIL',
                            style: TextStyle(
                              color: brandMuted,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Email Input field
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(color: brandCream, fontSize: 15),
                            cursorColor: brandRed,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: brandInputBg,
                              hintText: 'you@example.com',
                              hintStyle: const TextStyle(color: Color(0xFF5A524A), fontSize: 14),
                              contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandBorder, width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandRed, width: 1.2),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandRed, width: 1),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandRed, width: 1.2),
                              ),
                              errorStyle: const TextStyle(color: brandRed, fontSize: 12),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                              if (!emailRegex.hasMatch(value)) {
                                return 'Please enter a valid email address';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),

                          // PASSWORD Label and Forgot Password row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'PASSWORD',
                                style: TextStyle(
                                  color: brandMuted,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      backgroundColor: brandInputBg,
                                      content: Text(
                                        'Reset link has been sent to your email.',
                                        style: TextStyle(color: brandCream),
                                      ),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Forgot password?',
                                  style: TextStyle(
                                    color: brandRed,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Password Input field
                          TextFormField(
                            controller: _passwordController,
                            obscureText: true,
                            style: const TextStyle(color: brandCream, fontSize: 15),
                            cursorColor: brandRed,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: brandInputBg,
                              hintText: '••••••••',
                              hintStyle: const TextStyle(
                                color: Color(0xFF5A524A), 
                                fontSize: 14,
                                letterSpacing: 2.0,
                              ),
                              contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandBorder, width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandRed, width: 1.2),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandRed, width: 1),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: brandRed, width: 1.2),
                              ),
                              errorStyle: const TextStyle(color: brandRed, fontSize: 12),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 32),

                          // Sign in Button
                          SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _handleLogin,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: brandRed,
                                disabledBackgroundColor: brandRed.withOpacity(0.5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              child: _isLoading
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2.5,
                                      ),
                                    )
                                  : const Text(
                                      'Sign in',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),

                    // Divider: "or continue with"
                    Row(
                      children: const [
                        Expanded(child: Divider(color: Color(0xFF221A17), thickness: 1)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            'or continue with',
                            style: TextStyle(
                              color: brandMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: Color(0xFF221A17), thickness: 1)),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Social login stack (Vertically stacked)
                    // Google button
                    OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Google Sign-In coming soon!')),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: brandBorder),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: brandInputBg,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Premium custom painted Google G Logo
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CustomPaint(
                              painter: GoogleIconPainter(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Continue with Google',
                            style: TextStyle(
                              color: brandCream,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Apple button
                    OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Apple Sign-In coming soon!')),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: brandBorder),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: brandInputBg,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.apple,
                            color: brandCream,
                            size: 18,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Continue with Apple',
                            style: TextStyle(
                              color: brandCream,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Registration footer in Wrap
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          'No account? ',
                          style: TextStyle(
                            color: brandMuted,
                            fontSize: 14,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Registration page coming soon!')),
                            );
                          },
                          child: const Text(
                            'Create one',
                            style: TextStyle(
                              color: brandRed,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Custom Painter to draw a high-fidelity colored Google Logo 'G'
class GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double radius = w / 2;
    
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.22
      ..strokeCap = StrokeCap.square;
    
    final rect = Rect.fromCircle(center: Offset(w / 2, h / 2), radius: radius - paint.strokeWidth / 2);
    
    // Red segment
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, -2.4, 1.4, false, paint);
    
    // Yellow segment
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, -3.8, 1.4, false, paint);
    
    // Green segment
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, 0.8, 1.6, false, paint);
    
    // Blue segment
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, -1.0, 1.8, false, paint);
    
    // Draw horizontal bar of the 'G'
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    
    final barRect = Rect.fromLTWH(w * 0.5, h * 0.39, w * 0.45, h * 0.22);
    canvas.drawRect(barRect, barPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

