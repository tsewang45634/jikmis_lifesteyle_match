import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../pages/web_about_page.dart';
import '../pages/web_contact_page.dart';
import '../pages/web_home_page.dart';
import '../pages/web_homes_page.dart';
import '../pages/web_manage_page.dart';
import '../pages/web_saved_page.dart';
import '../pages/web_services_page.dart';

// The part that every PC page shares: photo background, rounded frame,
// menu at the top and icons on the left (design image 3).
class WebFrame extends StatelessWidget {
  final String selected;
  final Widget child;

  const WebFrame({super.key, required this.selected, required this.child});

  void openPage(BuildContext context, String name, Widget page) {
    // Do nothing if we are already on this page
    if (name == selected) return;

    Navigator.push(
      context,
      MaterialPageRoute(maintainState: false, builder: (context) => page),
    );
  }

  // One word in the top menu
  Widget buildMenuItem(BuildContext context, String name, Widget page) {
    Color boxColor = Colors.transparent;
    Color textColor = charcoal;
    if (name == selected) {
      boxColor = charcoal;
      textColor = Colors.white;
    }

    return InkWell(
      onTap: () {
        openPage(context, name, page);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
        decoration: BoxDecoration(
          color: boxColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(name, style: TextStyle(fontSize: 14, color: textColor)),
      ),
    );
  }

  // One icon on the left side
  Widget buildSideIcon(BuildContext context, String name, IconData icon, Widget page) {
    Color boxColor = Colors.transparent;
    Color iconColor = charcoal;
    if (name == selected) {
      boxColor = charcoal;
      iconColor = Colors.white;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: IconButton(
        tooltip: name,
        style: IconButton.styleFrom(
          backgroundColor: boxColor,
          fixedSize: const Size(46, 46),
        ),
        icon: Icon(icon, size: 20, color: iconColor),
        onPressed: () {
          openPage(context, name, page);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The frame is never smaller than 1060 x 640, so nothing gets squeezed
    double frameWidth = MediaQuery.of(context).size.width - 80;
    double frameHeight = MediaQuery.of(context).size.height - 60;
    if (frameWidth < 1060) {
      frameWidth = 1060;
    }
    if (frameWidth > 1500) {
      frameWidth = 1500;
    }
    if (frameHeight < 640) {
      frameHeight = 640;
    }
    if (frameHeight > 900) {
      frameHeight = 900;
    }

    // The home page shows the photo clearly, the other pages hide it more
    Color coverLeft = const Color(0xF2F1ECE6);
    Color coverRight = const Color(0xE0F1ECE6);
    if (selected == "Home") {
      coverLeft = const Color(0xE6F1ECE6);
      coverRight = const Color(0x40F1ECE6);
    }

    return Scaffold(
      backgroundColor: taupe,
      body: Stack(
        children: [
          // Faded photo behind the frame
          Positioned.fill(
            child: Image.asset("assets/images/boudha_sunset.jpg", fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: const Color(0xD9A99D90)),
          ),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  width: frameWidth,
                  height: frameHeight,
                  decoration: BoxDecoration(
                    color: cream,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(color: Colors.black38, blurRadius: 40, offset: Offset(0, 14)),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            "assets/images/boudha_sunset.jpg",
                            fit: BoxFit.cover,
                            alignment: Alignment.bottomCenter,
                          ),
                        ),

                        // Cream colour over the photo so the text is easy to read
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                stops: const [0.25, 0.8],
                                colors: [coverLeft, coverRight],
                              ),
                            ),
                          ),
                        ),

                        // The page itself
                        Positioned(
                          left: 118,
                          right: 26,
                          top: 84,
                          bottom: 0,
                          child: child,
                        ),

                        // Top menu
                        Positioned(
                          left: 26,
                          right: 26,
                          top: 14,
                          child: Row(
                            children: [
                              const Icon(Icons.home_work, size: 28, color: charcoal),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  "LIFEMATCH",
                                  style: TextStyle(
                                    fontSize: 14,
                                    letterSpacing: 5,
                                    color: charcoal,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: const Color(0xCCF1ECE6),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  children: [
                                    buildMenuItem(context, "Home", WebHomePage()),
                                    buildMenuItem(context, "Homes", WebHomesPage()),
                                    buildMenuItem(context, "Services", WebServicesPage()),
                                    buildMenuItem(context, "About", WebAboutPage()),
                                    buildMenuItem(context, "Contact", WebContactPage()),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      tooltip: "Search homes",
                                      style: IconButton.styleFrom(
                                        backgroundColor: const Color(0xCCF1ECE6),
                                        fixedSize: const Size(46, 46),
                                      ),
                                      icon: const Icon(Icons.search, size: 20, color: charcoal),
                                      onPressed: () {
                                        openPage(context, "Homes", WebHomesPage());
                                      },
                                    ),
                                    const SizedBox(width: 14),
                                    InkWell(
                                      onTap: () {
                                        openPage(context, "Homes", WebHomesPage());
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.fromLTRB(22, 4, 4, 4),
                                        decoration: BoxDecoration(
                                          color: charcoal,
                                          borderRadius: BorderRadius.circular(26),
                                        ),
                                        child: const Row(
                                          children: [
                                            Text(
                                              "Find My Match",
                                              style: TextStyle(fontSize: 13, color: Colors.white),
                                            ),
                                            SizedBox(width: 16),
                                            CircleAvatar(
                                              radius: 20,
                                              backgroundColor: Colors.white,
                                              child: Icon(Icons.arrow_forward, size: 18, color: charcoal),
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
                        ),

                        // Side menu
                        Positioned(
                          left: 18,
                          top: 110,
                          child: Container(
                            width: 74,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xE6F1ECE6),
                              borderRadius: BorderRadius.circular(38),
                              boxShadow: const [
                                BoxShadow(color: Colors.black12, blurRadius: 18),
                              ],
                            ),
                            child: Column(
                              children: [
                                buildSideIcon(context, "Home", Icons.home, WebHomePage()),
                                buildSideIcon(context, "Homes", Icons.grid_view, WebHomesPage()),
                                buildSideIcon(context, "Services", Icons.work_outline, WebServicesPage()),
                                buildSideIcon(context, "Saved", Icons.favorite_border, WebSavedPage()),
                                buildSideIcon(context, "Manage", Icons.admin_panel_settings_outlined, WebManagePage()),
                                buildSideIcon(context, "Contact", Icons.chat_outlined, WebContactPage()),
                                const SizedBox(height: 12),
                                InkWell(
                                  onTap: () {
                                    openPage(context, "About", WebAboutPage());
                                  },
                                  child: const CircleAvatar(
                                    radius: 24,
                                    backgroundImage: AssetImage("assets/images/terrace.jpg"),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  "About\nus",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 11, color: charcoal),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
