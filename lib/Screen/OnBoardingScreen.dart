import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screen/HomeScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          /// ---------- ViewPager2 -> PageView ----------
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: const [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Image(image: AssetImage("assets/images/firstimage.png")),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "Create ✨Dazziling✨\n Notes and to shine",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'Sharppostbolt20',
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "Mobile printing, is a\n technology that allows you to\n print documents directly from\n your smartphone",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontFamily: 'Sharppostbolt20',
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                    ),
                  ],
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Image(image: AssetImage("assets/images/secondimage.png")),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "Create ✨Dazziling✨\n Notes and to shine",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'Sharppostbolt20',
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "eliminates the need for\n physical cables or connecting\n your device to a computer",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontFamily: 'Sharppostbolt20',
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                    ),
                  ],
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Image(image: AssetImage("assets/images/thirdimage.png")),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "Create ✨Dazziling✨\n Notes and to shine",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'Sharppostbolt20',
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "Access your documents and \nprint when needed. From\n photos to PDFs and web \npages, contact and many",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontFamily: 'Sharppostbolt20',
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          /// ---------- Indicators (linearLayout2) ----------
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildIndicator(0, isLeftHead: false, isRightHead: true),
                _buildIndicator(1, isLeftHead: true, isRightHead: false),
                _buildIndicator(2, isLeftHead: false, isRightHead: true),
              ],
            ),
          ),

          /// ---------- Bottom Buttons (linearLayout) ----------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Continue Button
                GestureDetector(
                  onTap: () async {
                    if (currentPage < 2) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      prefs.setBool('seenOnboarding', true);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Homescreen(),
                        ),
                            (Route<dynamic> route) => false, // removes all previous routes
                      );

                      // Navigate to next screen
                    }
                  },
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(342),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/buttonbackground.png"),
                        // your image path
                        fit: BoxFit.cover, // makes image cover full container
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      currentPage < 2 ? "Continue" : "Get Started",
                      style: const TextStyle(
                        fontFamily: "Ubanto",
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// Skip Button
                Visibility(
                  maintainAnimation: true,
                  maintainState: true,
                  maintainSize: true,
                  visible: currentPage < 2,
                  child: GestureDetector(
                    onTap: () async {
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      prefs.setBool('seenOnboarding', true);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Homescreen(),
                        ),
                            (Route<dynamic> route) => false, // removes all previous routes
                      );
                      // Navigate to next screen directly
                    },
                    child: Container(
                      height: 44,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(342),
                        color: const Color(
                          0xFFECF1FF,
                        ), // replace with graybackground
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF787EBA),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build custom indicator (with image replacement)
  Widget _buildIndicator(
    int index, {
    required bool isLeftHead,
    required bool isRightHead,
  }) {
    bool isActive = currentPage == index;

    // Decide which image to show
    String imagePath;
    if (isLeftHead) {
      imagePath = isActive
          ? 'assets/images/bluevectorwithlefthead.png'
          : 'assets/images/grayvectorwithlefthead.png';
    } else if (isRightHead) {
      imagePath = isActive
          ? 'assets/images/bluevectorwithrighthead.png'
          : 'assets/images/grayvector.png';
    } else {
      imagePath = isActive
          ? 'assets/images/bluevector.png'
          : 'assets/images/grayvector.png';
    }

    return Container(
      margin: const EdgeInsets.only(right: 5),
      width: 12,
      height: 12,
      child: Image.asset(imagePath, fit: BoxFit.cover),
    );
  }
}
