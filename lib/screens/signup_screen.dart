import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/country_service.dart';
import '../utils/validators.dart';
import '../widgets/password_rules.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Brand colors (match Login)
  static const forest = Color(0xFF064734);

  final _formKey = GlobalKey<FormState>();

  final _firstCtrl = TextEditingController();
  final _lastCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  String _gender = "Male";
  String? _country;

  bool _agree = false;
  bool _loadingCountries = true;
  List<String> _countries = [];

  bool _obscurePass = true;
  bool _canSubmit = false;

  bool _showRules = false;

  @override
  void initState() {
    super.initState();
    _loadCountries();

    _firstCtrl.addListener(_recalcCanSubmit);
    _lastCtrl.addListener(_recalcCanSubmit);
    _mobileCtrl.addListener(_recalcCanSubmit);
    _emailCtrl.addListener(_recalcCanSubmit);
    _userCtrl.addListener(_recalcCanSubmit);
    _passCtrl.addListener(_recalcCanSubmit);
  }

  Future<void> _loadCountries() async {
    final list = await CountryService.fetchCountries();
    if (!mounted) return;
    setState(() {
      _countries = list;
      _loadingCountries = false;
    });
  }

  void _recalcCanSubmit() {
    final allFilled = _firstCtrl.text.trim().isNotEmpty &&
        _lastCtrl.text.trim().isNotEmpty &&
        _mobileCtrl.text.trim().isNotEmpty &&
        _emailCtrl.text.trim().isNotEmpty &&
        _userCtrl.text.trim().isNotEmpty &&
        _passCtrl.text.isNotEmpty &&
        (_country != null && _country!.isNotEmpty) &&
        _agree;

    final passOk = Validators.passwordValid(_passCtrl.text);
    final emailOk = Validators.email(_emailCtrl.text) == null;
    final mobileOk = Validators.mobile(_mobileCtrl.text) == null;

    final now = allFilled && passOk && emailOk && mobileOk;
    if (now != _canSubmit) setState(() => _canSubmit = now);
  }

  @override
  void dispose() {
    _firstCtrl.dispose();
    _lastCtrl.dispose();
    _mobileCtrl.dispose();
    _emailCtrl.dispose();
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    final user = UserModel(
      firstName: _firstCtrl.text.trim(),
      lastName: _lastCtrl.text.trim(),
      gender: _gender,
      mobile: _mobileCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      country: _country!,
      username: _userCtrl.text.trim(),
      password: _passCtrl.text,
    );

    await AuthService.saveUser(user);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sign Up successful! Please login.')),
    );
    Navigator.pop(context);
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
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.black.withOpacity(0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: forest.withOpacity(0.40), width: 1.2),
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

  Widget _sectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 2, bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: forest.withOpacity(0.9)),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: forest.withOpacity(0.95),
              fontWeight: FontWeight.w900,
              fontSize: 14.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _brandLogo() {
    return Container(
      height: 56,
      width: 56,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/authenty_logo.png',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Icon(
            Icons.shield_outlined,
            color: Colors.white.withOpacity(0.95),
            size: 28,
          ),
        ),
      ),
    );
  }


  Widget _softBokeh() {
    Widget dot(double size, Alignment a, double opacity) {
      return Align(
        alignment: a,
        child: Container(
          height: size,
          width: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(opacity),
          ),
        ),
      );
    }

    return Positioned.fill(
      child: IgnorePointer(
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Stack(
            children: [
              dot(160, const Alignment(0.90, -0.15), 0.065),
              dot(120, const Alignment(-0.90, 0.70), 0.055),
              dot(200, const Alignment(0.75, 0.95), 0.050),
              dot(100, const Alignment(-0.10, 0.25), 0.040),
            ],
          ),
        ),
      ),
    );
  }


  Widget _genderSegment() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _genderChip(label: "Male"),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _genderChip(label: "Female"),
          ),
        ],
      ),
    );
  }

  Widget _genderChip({required String label}) {
    final selected = _gender == label;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        setState(() => _gender = label);
        _recalcCanSubmit();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: selected ? forest : Colors.transparent,
          border: Border.all(
            color: selected ? forest : Colors.black.withOpacity(0.08),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selected ? Icons.check_circle : Icons.circle_outlined,
              size: 18,
              color: selected ? Colors.white : forest.withOpacity(0.6),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: selected ? Colors.white : Colors.black.withOpacity(0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF064734),
              Color(0xFFBFEFC7),
              Color(0xFFF4FFF0),
              Colors.white,
            ],
            stops: [0.0, 0.40, 0.75, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [

            _softBokeh(),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [

                          Column(
                            children: [
                              _brandLogo(),
                              const SizedBox(height: 12),
                              const Text(
                                'Authenty',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Secure access made easier',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.85),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          Text(
                            'Create Account',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: forest.withOpacity(0.95),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Create your account in a minute.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black.withOpacity(0.60),
                            ),
                          ),

                          const SizedBox(height: 18),


                          Container(
                            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.96),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.black.withOpacity(0.06),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 20,
                                  offset: const Offset(0, 12),
                                  color: Colors.black.withOpacity(0.08),
                                ),
                              ],
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _sectionHeader(
                                    'Personal Details',
                                    Icons.person_outline,
                                  ),

                                  TextFormField(
                                    controller: _firstCtrl,
                                    textInputAction: TextInputAction.next,
                                    decoration: _fieldDecoration(
                                      hint: 'First Name',
                                      icon: Icons.badge_outlined,
                                    ),
                                    validator: (v) => Validators.requiredField(
                                      v,
                                      'First Name is required',
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  TextFormField(
                                    controller: _lastCtrl,
                                    textInputAction: TextInputAction.next,
                                    decoration: _fieldDecoration(
                                      hint: 'Last Name',
                                      icon: Icons.badge_outlined,
                                    ),
                                    validator: (v) => Validators.requiredField(
                                      v,
                                      'Last Name is required',
                                    ),
                                  ),
                                  const SizedBox(height: 12),


                                  _genderSegment(),

                                  const SizedBox(height: 16),

                                  _sectionHeader(
                                    'Account Information',
                                    Icons.info_outline,
                                  ),

                                  TextFormField(
                                    controller: _mobileCtrl,
                                    keyboardType: TextInputType.phone,
                                    textInputAction: TextInputAction.next,
                                    decoration: _fieldDecoration(
                                      hint: 'Mobile Number',
                                      icon: Icons.phone_outlined,
                                    ),
                                    validator: Validators.mobile,
                                  ),
                                  const SizedBox(height: 12),

                                  TextFormField(
                                    controller: _emailCtrl,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    decoration: _fieldDecoration(
                                      hint: 'Email',
                                      icon: Icons.email_outlined,
                                    ),
                                    validator: Validators.email,
                                  ),
                                  const SizedBox(height: 12),

                                  TextFormField(
                                    controller: _userCtrl,
                                    textInputAction: TextInputAction.next,
                                    decoration: _fieldDecoration(
                                      hint: 'Username',
                                      icon: Icons.alternate_email,
                                    ),
                                    validator: (v) => Validators.requiredField(
                                      v,
                                      'Username is required',
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  _loadingCountries
                                      ? ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: const LinearProgressIndicator(),
                                  )
                                      : DropdownButtonFormField<String>(
                                    value: _country,
                                    isExpanded: true,
                                    items: _countries
                                        .map(
                                          (c) => DropdownMenuItem(
                                        value: c,
                                        child: Text(
                                          c,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                        .toList(),
                                    onChanged: (v) {
                                      setState(() => _country = v);
                                      _recalcCanSubmit();
                                    },
                                    decoration: _fieldDecoration(
                                      hint: 'Select Country',
                                      icon: Icons.public,
                                    ),
                                    validator: (v) =>
                                    (v == null || v.isEmpty)
                                        ? 'Country is required'
                                        : null,
                                  ),

                                  const SizedBox(height: 16),

                                  _sectionHeader('Security', Icons.lock_outline),

                                  TextFormField(
                                    controller: _passCtrl,
                                    obscureText: _obscurePass,
                                    textInputAction: TextInputAction.done,
                                    decoration: _fieldDecoration(
                                      hint: 'Password',
                                      icon: Icons.lock_outline,
                                      suffixIcon: IconButton(
                                        splashRadius: 20,
                                        icon: Icon(
                                          _obscurePass
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                          color: forest.withOpacity(0.75),
                                        ),
                                        onPressed: () => setState(
                                              () => _obscurePass = !_obscurePass,
                                        ),
                                      ),
                                    ),
                                    validator: Validators.password,
                                  ),

                                  const SizedBox(height: 10),


                                  Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: Colors.black.withOpacity(0.08),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        ListTile(
                                          dense: true,
                                          visualDensity: VisualDensity.compact,
                                          leading: Icon(
                                            Icons.rule_folder_outlined,
                                            color: forest.withOpacity(0.85),
                                            size: 20,
                                          ),
                                          title: Text(
                                            'Password requirements',
                                            style: TextStyle(
                                              color: forest.withOpacity(0.95),
                                              fontWeight: FontWeight.w900,
                                              fontSize: 13.5,
                                            ),
                                          ),
                                          trailing: Icon(
                                            _showRules
                                                ? Icons.expand_less
                                                : Icons.expand_more,
                                            color: forest.withOpacity(0.7),
                                          ),
                                          onTap: () => setState(
                                                () => _showRules = !_showRules,
                                          ),
                                        ),
                                        if (_showRules)
                                          Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              12,
                                              0,
                                              12,
                                              12,
                                            ),
                                            child:
                                            PasswordRules(controller: _passCtrl),
                                          ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  CheckboxListTile(
                                    value: _agree,
                                    onChanged: (v) {
                                      setState(() => _agree = v ?? false);
                                      _recalcCanSubmit();
                                    },
                                    title: const Text(
                                      'I agree to the Terms & Conditions',
                                    ),
                                    controlAffinity:
                                    ListTileControlAffinity.leading,
                                    contentPadding: EdgeInsets.zero,
                                    activeColor: forest,
                                  ),

                                  const SizedBox(height: 10),


                                  SizedBox(
                                    width: double.infinity,
                                    height: 54,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: forest,
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                      ),
                                      onPressed: _canSubmit ? _signup : null,
                                      child: const Text(
                                        'Create Account',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 14),

                                  SizedBox(
                                    width: double.infinity,
                                    height: 48,
                                    child: OutlinedButton.icon(
                                      onPressed: () => Navigator.pop(context),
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
                                          color: Colors.black.withOpacity(0.10),
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
