import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/auth_service.dart';
import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  static const forestTop = Color(0xFF0A3F2C);
  static const forestMid = Color(0xFF0F6F4F);
  static const forestBot = Color(0xFF2E8B57);


  static const forest = Color(0xFF064734);

  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _obscure = true;
  bool _canLogin = false;

  @override
  void initState() {
    super.initState();
    _usernameCtrl.addListener(_recalc);
    _passwordCtrl.addListener(_recalc);
  }

  void _recalc() {
    final now =
        _usernameCtrl.text.trim().isNotEmpty && _passwordCtrl.text.isNotEmpty;
    if (now != _canLogin) setState(() => _canLogin = now);
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final user = await AuthService.getUser();
    if (!mounted) return;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No account found. Please Sign Up first.')),
      );
      return;
    }

    final u = _usernameCtrl.text.trim();
    final p = _passwordCtrl.text;

    if (u == user.username && p == user.password) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid username or password')),
      );
    }
  }


  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.black.withOpacity(0.45)),
      prefixIcon: Icon(icon, color: forest.withOpacity(0.78), size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: const Color(0xFFF8FBF7),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.black.withOpacity(0.07)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: forest.withOpacity(0.35), width: 1.2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.red.withOpacity(0.7)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.red.withOpacity(0.9), width: 1.2),
      ),
    );
  }


  Widget _brandLogo() {
    return Container(
      height: 62,
      width: 62,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.12),
            blurRadius: 26,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.16),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.22)),
            ),
            child: Center(
              child: Image.asset(
                'assets/authenty_logo.png',
                height: 34,
                width: 34,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.shield_outlined,
                  color: Colors.white.withOpacity(0.95),
                  size: 30,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _primaryButton({required VoidCallback? onPressed, required String text}) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              forest,
              forest.withOpacity(0.92),
              const Color(0xFF0F6F4F),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.transparent,
            disabledForegroundColor: Colors.white.withOpacity(0.65),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 16,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (_) => SystemNavigator.pop(),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                forestTop,
                forestMid,
                Color(0xFFBFEFC7),
                Color(0xFFF7FFF0),
                Colors.white,
              ],
              stops: [0.0, 0.22, 0.48, 0.78, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: [
              // Soft radial highlight (premium, no bubbles)
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0.0, -0.25),
                        radius: 0.95,
                        colors: [
                          Colors.white.withOpacity(0.14),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),


              SafeArea(
                top: false,
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(22, 10, 22, 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [

                          Column(
                            children: [
                              const SizedBox(height: 10),
                              _brandLogo(),
                              const SizedBox(height: 12),
                              const Text(
                                'Authenty',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Secure access made easier',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.86),
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 22),

                          Text(
                            'Welcome back',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: forest.withOpacity(0.95),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Please login to your account.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black.withOpacity(0.60),
                            ),
                          ),

                          const SizedBox(height: 18),


                          Container(
                            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.94),
                              borderRadius: BorderRadius.circular(26),
                              border: Border.all(
                                color: Colors.black.withOpacity(0.06),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 22,
                                  offset: const Offset(0, 14),
                                  color: Colors.black.withOpacity(0.08),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(26),
                              child: BackdropFilter(
                                filter:
                                ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    children: [
                                      Text(
                                        'Login',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w900,
                                          color: forest.withOpacity(0.92),
                                          letterSpacing: 0.2,
                                        ),
                                      ),
                                      const SizedBox(height: 16),

                                      TextFormField(
                                        controller: _usernameCtrl,
                                        textInputAction: TextInputAction.next,
                                        decoration: _fieldDecoration(
                                          hint: 'Username',
                                          icon: Icons.person_outline,
                                        ),
                                        validator: (v) =>
                                        (v == null || v.trim().isEmpty)
                                            ? 'Username is required'
                                            : null,
                                      ),
                                      const SizedBox(height: 12),

                                      TextFormField(
                                        controller: _passwordCtrl,
                                        obscureText: _obscure,
                                        textInputAction: TextInputAction.done,
                                        onFieldSubmitted: (_) {
                                          if (_canLogin) _login();
                                        },
                                        decoration: _fieldDecoration(
                                          hint: 'Password',
                                          icon: Icons.lock_outline,
                                          suffixIcon: IconButton(
                                            splashRadius: 20,
                                            icon: Icon(
                                              _obscure
                                                  ? Icons.visibility
                                                  : Icons.visibility_off,
                                              color: forest.withOpacity(0.75),
                                            ),
                                            onPressed: () => setState(
                                                    () => _obscure = !_obscure),
                                          ),
                                        ),
                                        validator: (v) => (v == null || v.isEmpty)
                                            ? 'Password is required'
                                            : null,
                                      ),

                                      const SizedBox(height: 18),


                                      Opacity(
                                        opacity: _canLogin ? 1.0 : 0.45,
                                        child: _primaryButton(
                                          onPressed: _canLogin ? _login : null,
                                          text: 'Login',
                                        ),
                                      ),

                                      const SizedBox(height: 14),

                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Don't have an account? ",
                                            style: TextStyle(
                                              color:
                                              Colors.black.withOpacity(0.65),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                  const SignUpScreen(),
                                                ),
                                              );
                                            },
                                            child: const Text(
                                              'Sign Up',
                                              style: TextStyle(
                                                color: forest,
                                                fontWeight: FontWeight.w900,
                                                decoration:
                                                TextDecoration.underline,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 14),

                                      SizedBox(
                                        width: double.infinity,
                                        height: 48,
                                        child: OutlinedButton.icon(
                                          onPressed: () => SystemNavigator.pop(),
                                          icon: Icon(
                                            Icons.arrow_back,
                                            color: forest.withOpacity(0.9),
                                            size: 18,
                                          ),
                                          label: Text(
                                            'Back',
                                            style: TextStyle(
                                              color: forest.withOpacity(0.9),
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            side: BorderSide(
                                              color:
                                              Colors.black.withOpacity(0.10),
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(20),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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
