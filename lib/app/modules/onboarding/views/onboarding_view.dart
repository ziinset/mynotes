import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});
  @override
  Widget build(BuildContext context) {
    final Color primaryBlue = const Color(0xFF6C7AF0);
    final Color cream = const Color(0xFFFBF6EA);
    final Size screenSize = MediaQuery.of(context).size;
    final double headerHeight = screenSize.height * 0.35;
    final double titleFontSize = screenSize.width < 340 ? 24 : 28;
    final double subtitleFontSize = screenSize.width < 340 ? 12 : 13.5;
    final double welcomeFontSize = screenSize.width < 360 ? 28 : 32;
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                children: [
                  Container(
                    height: headerHeight.clamp(260, 380),
                    color: Colors.white, // background seen in rounded corners
                  ),
                  Container(
                    height: headerHeight.clamp(260, 380),
                    decoration: const BoxDecoration(
                      color: Color(0xFF6C7AF0),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(36),
                        bottomRight: Radius.circular(36),
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/img/logo.png',
                            width: screenSize.width * 0.28,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'My Notes',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Curahkan hatimu lewat sini!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: subtitleFontSize,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome',
                      style: TextStyle(
                        color: primaryBlue,
                        fontSize: welcomeFontSize,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Kadang ide datang tiba-tiba, kadang perasaan butuh tempat bercerita.\n'
                      'Di sini, kamu bebas menulis apa saja.\n'
                      'My Notes, ruang kecil untuk hati dan pikiranmu.\n'
                      'Mulailah menulis hari ini, dan lihat bagaimana kata-kata mengubah hidupmu.',
                      style: TextStyle(
                        fontSize: screenSize.width < 360 ? 13.5 : 14.5,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final bool stacked = constraints.maxWidth < 360;
                        final EdgeInsets btnPadding =
                            const EdgeInsets.symmetric(vertical: 14);
                        final RoundedRectangleBorder shape =
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            );
                        if (stacked) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryBlue,
                                  foregroundColor: Colors.white,
                                  elevation: 6,
                                  shadowColor: Colors.black26,
                                  padding: btnPadding,
                                  shape: shape,
                                ),
                                onPressed: () => Get.toNamed('/login'),
                                child: const Text(
                                  'Login',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                              const SizedBox(height: 14),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: primaryBlue,
                                  elevation: 4,
                                  shadowColor: Colors.black26,
                                  padding: btnPadding,
                                  shape: shape,
                                ),
                                onPressed: () => Get.toNamed('/register'),
                                child: const Text(
                                  'Register',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          );
                        }
                        return Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryBlue,
                                  foregroundColor: Colors.white,
                                  elevation: 6,
                                  shadowColor: Colors.black26,
                                  padding: btnPadding,
                                  shape: shape,
                                ),
                                onPressed: () => Get.toNamed('/login'),
                                child: const Text(
                                  'Login',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: primaryBlue,
                                  elevation: 4,
                                  shadowColor: Colors.black26,
                                  padding: btnPadding,
                                  shape: shape,
                                ),
                                onPressed: () => Get.toNamed('/register'),
                                child: const Text(
                                  'Register',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
