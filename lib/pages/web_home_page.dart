import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/web_frame.dart';
import 'web_detail_page.dart';
import 'web_homes_page.dart';
import 'web_services_page.dart';

class WebHomePage extends StatefulWidget {
  const WebHomePage({super.key});

  @override
  State<WebHomePage> createState() => _WebHomePageState();
}

class _WebHomePageState extends State<WebHomePage> {
  // Which home is in the "Featured home" card: 1, 2 or 3
  int featuredNumber = 1;

  Property getFeaturedHome() {
    if (featuredNumber == 1) {
      return patan;
    } else if (featuredNumber == 2) {
      return thamel;
    } else {
      return boudha;
    }
  }

  void showNext() {
    setState(() {
      featuredNumber = featuredNumber + 1;
      if (featuredNumber > 3) {
        featuredNumber = 1;
      }
    });
  }

  void showPrevious() {
    setState(() {
      featuredNumber = featuredNumber - 1;
      if (featuredNumber < 1) {
        featuredNumber = 3;
      }
    });
  }

  void openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(maintainState: false, builder: (context) => page),
    );
  }

  // Small line that is dark for the home being shown
  Widget buildDash(int number) {
    Color dashColor = Colors.black26;
    if (number == featuredNumber) {
      dashColor = charcoal;
    }
    return Container(
      width: 18,
      height: 2,
      margin: const EdgeInsets.only(right: 6),
      color: dashColor,
    );
  }

  Widget buildNumber(IconData icon, String number, String label) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: charcoal),
          const SizedBox(height: 10),
          Text(
            number,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w500, color: charcoal),
          ),
          Text(label, style: const TextStyle(fontSize: 11, color: charcoal)),
        ],
      ),
    );
  }

  Widget buildSideWord(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, letterSpacing: 1, color: charcoal),
      ),
    );
  }

  // Card at the bottom left with the photo and the two arrows
  Widget buildFeaturedCard() {
    Property home = getFeaturedHome();

    return Container(
      height: 188,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xF2F1ECE6),
        borderRadius: BorderRadius.circular(34),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(home.photo1, width: 155, height: 162, fit: BoxFit.cover),
              ),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xE6F1ECE6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "FEATURED HOME",
                    style: TextStyle(fontSize: 9, letterSpacing: 1, color: charcoal),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "0$featuredNumber / 03",
                    style: const TextStyle(fontSize: 11, color: charcoal),
                  ),
                ),
                Text(
                  home.name,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: charcoal),
                ),
                const SizedBox(height: 4),
                Text(
                  "${getMatchScore(home)}% match, ${getPriceText(home)}",
                  style: const TextStyle(fontSize: 11, color: webGrey),
                ),
                const SizedBox(height: 4),
                InkWell(
                  onTap: () {
                    openPage(WebDetailPage(property: home));
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Text("View Home", style: TextStyle(fontSize: 12, color: charcoal)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 14, color: charcoal),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    buildDash(1),
                    buildDash(2),
                    buildDash(3),
                    const Spacer(),
                    IconButton(
                      tooltip: "Previous home",
                      style: IconButton.styleFrom(backgroundColor: creamDark),
                      icon: const Icon(Icons.arrow_back, size: 18, color: charcoal),
                      onPressed: showPrevious,
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      tooltip: "Next home",
                      style: IconButton.styleFrom(backgroundColor: Colors.black),
                      icon: const Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                      onPressed: showNext,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WebFrame(
      selected: "Home",
      child: Stack(
        children: [
          // Heading and buttons
          Positioned(
            left: 16,
            top: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "BUDGET  —  COMMUTE  —  LIFESTYLE",
                  style: TextStyle(fontSize: 11, letterSpacing: 3, color: charcoal),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Homes",
                  style: TextStyle(
                    fontFamily: "Marcellus",
                    fontSize: 58,
                    height: 1.05,
                    color: charcoal,
                  ),
                ),
                const Row(
                  children: [
                    Text(
                      "That ",
                      style: TextStyle(
                        fontFamily: "Marcellus",
                        fontSize: 58,
                        height: 1.05,
                        color: charcoal,
                      ),
                    ),
                    Text(
                      "Fit You",
                      style: TextStyle(
                        fontFamily: "Marcellus",
                        fontSize: 58,
                        height: 1.05,
                        color: brown,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  "We match rooms and apartments with\nyour budget, your commute and your life.",
                  style: TextStyle(fontSize: 14, height: 1.5, color: charcoal),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: charcoal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      ),
                      onPressed: () {
                        openPage(WebHomesPage());
                      },
                      child: const Row(
                        children: [
                          Text("Explore Homes", style: TextStyle(fontSize: 13)),
                          SizedBox(width: 14),
                          Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    InkWell(
                      onTap: () {
                        openPage(WebServicesPage());
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(21),
                              border: Border.all(color: charcoal),
                            ),
                            child: const Icon(Icons.play_arrow, size: 20, color: charcoal),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "How It Works",
                            style: TextStyle(fontSize: 13, color: charcoal),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Four words on the right with a line beside them
          Positioned(
            right: 10,
            top: 20,
            child: Container(
              padding: const EdgeInsets.only(left: 14),
              decoration: const BoxDecoration(
                border: Border(left: BorderSide(color: charcoal)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildSideWord("BUDGET"),
                  buildSideWord("COMMUTE"),
                  buildSideWord("GYM"),
                  buildSideWord("SHOPS"),
                ],
              ),
            ),
          ),

          // Three cards at the bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(flex: 11, child: buildFeaturedCard()),
                const SizedBox(width: 20),
                Expanded(
                  flex: 9,
                  child: Container(
                    height: 142,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: const Color(0xD9F1ECE6),
                      borderRadius: BorderRadius.circular(34),
                    ),
                    child: Row(
                      children: [
                        buildNumber(Icons.apartment, "3", "Sample homes"),
                        Container(width: 1, height: 90, color: Colors.black12),
                        const SizedBox(width: 20),
                        buildNumber(Icons.place_outlined, "3", "City areas"),
                        Container(width: 1, height: 90, color: Colors.black12),
                        const SizedBox(width: 20),
                        buildNumber(Icons.star_border, "7", "Match scores"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                InkWell(
                  onTap: () {
                    openPage(WebHomesPage());
                  },
                  child: Container(
                    width: 172,
                    height: 188,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xF02C2B27),
                      borderRadius: BorderRadius.circular(34),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundImage: AssetImage("assets/images/boudha_3.jpg"),
                            ),
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.north_east, size: 16, color: charcoal),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Bring Your Life Home",
                          style: TextStyle(fontSize: 15, height: 1.25, color: Colors.white),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Tell us how you live.",
                          style: TextStyle(fontSize: 11, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
