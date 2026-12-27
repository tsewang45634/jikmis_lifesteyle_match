import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import 'home_page.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  // One small line under the photos
  // Container is a box. BoxDecoration gives the box its colour and round corners.
  Widget buildLine(Color color, double width) {
    return Container(
      width: width,
      height: 4,
      margin: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const SizedBox(
                  width: 320,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "We Bring",
                        style: TextStyle(
                          fontFamily: "Syne",
                          fontSize: 17,
                          color: navy,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "The Best Homes\nFor Your Life",
                        style: TextStyle(
                          fontFamily: "Syne",
                          fontSize: 32,
                          height: 1.25,
                          fontWeight: FontWeight.w700,
                          color: navy,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Two photos, one on top of the other
                // Stack puts widgets on top of each other. Positioned says where each one goes.
                // Image.asset shows a photo from the assets/images folder.
                SizedBox(
                  width: 300,
                  height: 300,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(85),
                            topRight: Radius.circular(85),
                            bottomLeft: Radius.circular(18),
                            bottomRight: Radius.circular(18),
                          ),
                          child: Image.asset(
                            "assets/images/terrace.jpg",
                            width: 170,
                            height: 230,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: const [
                              BoxShadow(color: Colors.black26, blurRadius: 24),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              "assets/images/boudha_1.jpg",
                              width: 165,
                              height: 215,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildLine(navy, 26),
                    buildLine(navy, 26),
                    buildLine(skyBlue, 48),
                  ],
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: 230,
                  height: 62,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(maintainState: false, builder: (context) => HomePage()),
                      );
                    },
                    child: const Text(
                      "Start Your Search",
                      style: TextStyle(fontFamily: "Syne", fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
