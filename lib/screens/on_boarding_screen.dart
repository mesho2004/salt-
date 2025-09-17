import 'package:flutter/material.dart';
import 'package:salt_plus/screens/auth/presentation/login_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  final Color primaryColor = Color(0xFF0F1245);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Stack(
          children: [
            PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  isLastPage = index == 2;
                });
              },
              children: [
                buildPage(
                  icon: Icons.attach_money,
                  title: "Boost Your restaurant profits",
                  description:
                      "Control costs & reduce waste to increase net profit.",
                ),
                buildPage(
                  icon: Icons.show_chart,
                  title: "Smarter decisions with AI forecasting",
                  description:
                      "Predict dish performance before adding it to the menu.",
                ),
                buildPage(
                  icon: Icons.card_giftcard,
                  title: "Keep Your customers coming back",
                  description:
                      "Loyalty programs & smart offers to increase retention",
                ),
              ],
            ),

            Positioned(
              top: 10,
              right: 15,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: StadiumBorder(),
                ),
                onPressed: () => _controller.jumpToPage(2),
                child: Text(
                  "Skip",
                  style: TextStyle(color: primaryColor),
                ),
              ),
            ),

            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: WormEffect(
                      dotColor: Colors.grey,
                      activeDotColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  if (isLastPage)
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: StadiumBorder(),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_)=> LoginScreen()));
                      },
                      child: Text(
                        "Get started",
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPage({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 80),
          SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
