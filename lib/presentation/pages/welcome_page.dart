import 'package:flutter/material.dart';
import 'login_page.dart'; // Where we go after onboarding
class OnboardingContent {
  final String title;
  final String description;
  final String image;

  OnboardingContent({required this.title, required this.description, required this.image});
}

final List<OnboardingContent> contents = [
  OnboardingContent(
    title: "Fresh Arrivals",
    description: "Explore the latest trends from top global brands.",
    image: "https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=2070",
  ),
  OnboardingContent(
    title: "Secure Payments",
    description: "Shop with confidence using our encrypted gateways.",
    image: "https://images.unsplash.com/photo-1563013544-824ae1b704d3?q=80&w=2070",
  ),
  OnboardingContent(
    title: "Fast Delivery",
    description: "Get your items delivered to your door within 24 hours.",
    image: "https://images.unsplash.com/photo-1586880244406-556ebe35f28e?q=80&w=1974",
  ),
];


class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  int currentIndex = 0;
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Helper to build the dots
  Widget buildDot(int index, BuildContext context) {
    return Container(
      height: 8,
      width: currentIndex == index ? 24 : 8, // Active dot is wider
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentIndex == index ? Colors.white : Colors.white.withOpacity(0.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Sliding Backgrounds
          PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => currentIndex = index),
            itemCount: contents.length,
            itemBuilder: (_, i) {
              return Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(contents[i].image),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black.withOpacity(0.3), Colors.black.withOpacity(0.8)],
                    ),
                  ),
                ),
              );
            },
          ),

          // 2. Skip Button (Upper Right)
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
                onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                ),
              child: const Text("Skip", style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),

          // 3. Text & Bottom Controls
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contents[currentIndex].title,
                    style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    contents[currentIndex].description,
                    style: const TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                  const SizedBox(height: 30),
                  
                  // 4. Dot Indicators
                  Row(
                    children: List.generate(
                      contents.length,
                      (index) => buildDot(index, context),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // 5. Action Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        if (currentIndex == contents.length - 1) {
                           // Navigate to Main Navigation Page
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginPage()),
                          );
                          return;

                        }
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(
                        currentIndex == contents.length - 1 ? "Get Started" : "Next",
                        style: const TextStyle(color: Colors.black, fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}