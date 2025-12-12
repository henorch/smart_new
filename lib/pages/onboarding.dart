import 'package:flutter/material.dart';
import 'package:smartnews/component/auth/signup.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();
  bool lastPage = false;

  @override
  void initState() {
    super.initState();
    startAutoSlide();
  }

  /// Auto-slide function
  void startAutoSlide() {
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;

      int nextPage = _pageController.page!.toInt() + 1;

      if (nextPage > 2) {
        nextPage = 0;
      }

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );

      startAutoSlide();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// PAGEVIEW
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => lastPage = index == 2);
            },
            children: const [
              OnboardingItem(
                icon: Icon(Icons.article_outlined, size: 200),
                title: "Welcome",
                subtitle: "Welcome to Smooth AI",
              ),
              OnboardingItem(
                icon: Icon(Icons.recommend_outlined, size: 200),
                title: "AI Recommendation",
                subtitle:
                    "Our AI recommends news you're most likely to read.",
              ),
              OnboardingItem(
                icon: Icon(Icons.connected_tv, size: 200),
                title: "Meet Matomi",
                subtitle:
                    "Matomi, your virtual assistant, makes news reading delightful.",
              ),
            ],
          ),

          /// PAGE INDICATOR
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                effect: const WormEffect(
                  dotWidth: 12,
                  dotHeight: 12,
                  spacing: 10,
                  activeDotColor: Colors.blue,
                ),
              ),
            ),
          ),

          /// BOTTOM BUTTONS
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// SKIP
                if (!lastPage)
                  TextButton(
                    onPressed: () {
                      _pageController.jumpToPage(2);
                    },
                    child: const Text("Skip"),
                  ),

                /// NEXT or GET STARTED
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    if (lastPage) {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Signup()));
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(lastPage ? "Get Started" : "Next"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingItem extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;

  const OnboardingItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
