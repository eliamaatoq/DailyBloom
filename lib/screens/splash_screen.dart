import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/app_data.dart';
import '../services/storage_service.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 900,
      ),
    )..repeat(reverse: true);

    loadApp();
  }

  Future<void> loadApp() async {
    final appData = Provider.of<AppData>(
      context,
      listen: false,
    );

    await appData.loadData();

    await Future.delayed(
      const Duration(
        seconds: 2,
      ),
    );

    final loggedIn =
    await StorageService.isLoggedIn();

    if (!mounted) return;

    if (loggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xffE8F5E9),
              Color(0xffC8E6C9),
              Color(0xff81C784),
            ],
          ),
        ),

        child: SafeArea(
          child: Center(
            child: AnimatedBuilder(
              animation: _controller,

              builder: (context, child) {
                return Transform.scale(
                  scale:
                  1 +
                      (_controller.value *
                          0.08),

                  child: child,
                );
              },

              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: const [
                  Text(
                    "🌸",
                    style: TextStyle(
                      fontSize: 110,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "DailyBloom",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      Color(0xff1B5E20),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Grow one habit,\nbloom every day.",
                    textAlign:
                    TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color:
                      Color(0xff2E7D32),
                    ),
                  ),

                  SizedBox(height: 50),

                  SizedBox(
                    width: 50,
                    height: 50,
                    child:
                    CircularProgressIndicator(
                      strokeWidth: 4,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Loading your garden...",
                    style: TextStyle(
                      fontSize: 16,
                      color:
                      Color(0xff2E7D32),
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
}