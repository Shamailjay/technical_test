import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final UserModel user;
  const HomeScreen({super.key, required this.user});

  static const forest = Color(0xFF064734);

  Future<void> _logout(BuildContext context) async {
    await AuthService.clearUser();
    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
    );
  }

  Widget _brandLogo() {
    return Container(
      height: 58,
      width: 58,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/authenty_logo.png',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.shield_outlined,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }

  Widget _detailTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
      ),
      child: ListTile(
        dense: true,
        leading: Icon(icon, color: forest.withOpacity(0.85), size: 20),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: forest.withOpacity(0.85),
          ),
        ),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: Colors.black.withOpacity(0.75),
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
                Color(0xFF064734),
                Color(0xFFBFEFC7),
                Color(0xFFF7FFF0),
                Colors.white,
              ],
              stops: [0.0, 0.40, 0.75, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: ConstrainedBox(
                    constraints:
                    BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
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
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Secure access made easier',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 28),

                          Text(
                            'Welcome, ${user.firstName}!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: forest.withOpacity(0.95),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Here are your account details.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13.5,
                              color: Colors.black.withOpacity(0.60),
                            ),
                          ),

                          const SizedBox(height: 28),


                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.96),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                  color: Colors.black.withOpacity(0.06)),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 20,
                                  offset: const Offset(0, 12),
                                  color: Colors.black.withOpacity(0.08),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [

                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: forest.withOpacity(0.06),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 26,
                                        backgroundColor:
                                        forest.withOpacity(0.18),
                                        child: Icon(
                                          Icons.person,
                                          color:
                                          forest.withOpacity(0.78),
                                          size: 28,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${user.firstName} ${user.lastName}',
                                              style: TextStyle(
                                                fontSize: 16.5,
                                                fontWeight: FontWeight.w900,
                                                color: forest
                                                    .withOpacity(0.95),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              user.email,
                                              style: TextStyle(
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black
                                                    .withOpacity(0.60),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 16),

                                _detailTile(
                                  icon: Icons.alternate_email,
                                  title: 'Username',
                                  value: user.username,
                                ),
                                const SizedBox(height: 12),
                                _detailTile(
                                  icon: Icons.public,
                                  title: 'Country',
                                  value: user.country,
                                ),
                                const SizedBox(height: 12),
                                _detailTile(
                                  icon: Icons.phone_outlined,
                                  title: 'Mobile',
                                  value: user.mobile,
                                ),
                                const SizedBox(height: 12),
                                _detailTile(
                                  icon: Icons.wc,
                                  title: 'Gender',
                                  value: user.gender,
                                ),

                                const SizedBox(height: 20),

                                SizedBox(
                                  height: 52,
                                  child: OutlinedButton.icon(
                                    onPressed: () => _logout(context),
                                    icon:
                                    const Icon(Icons.logout, size: 18),
                                    label: const Text(
                                      'Logout',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 15,
                                      ),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor:
                                      Colors.red.shade700,
                                      side: BorderSide(
                                          color: Colors.red.shade200),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(20),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                SizedBox(
                                  height: 50,
                                  child: OutlinedButton.icon(
                                    onPressed: () => SystemNavigator.pop(),
                                    icon: Icon(Icons.arrow_back,
                                        size: 18,
                                        color:
                                        forest.withOpacity(0.9)),
                                    label: Text(
                                      'Back',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        color:
                                        forest.withOpacity(0.9),
                                      ),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide(
                                          color: Colors.black
                                              .withOpacity(0.10)),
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

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
