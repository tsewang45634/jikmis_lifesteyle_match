import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/bottom_bar.dart';
import 'detail_page.dart';
import 'profile_page.dart';
import 'results_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String category = "All";

  // A home is shown if its score for the chosen category is 90 or more
  bool isShown(Property property) {
    if (getHiddenReason(property) != "") {
      return false;
    }
    if (category == "Commute") {
      return getCommuteScore(property) >= 90;
    } else if (category == "Gym") {
      return property.gymScore >= 90;
    } else if (category == "Shops") {
      return property.shopsScore >= 90;
    } else {
      return true;
    }
  }

  // One category button
  // InkWell makes the box tappable
  Widget buildCategory(String name, IconData icon) {
    Color boxColor = softGrey;
    Color textColor = navy;
    if (category == name) {
      boxColor = navy;
      textColor = Colors.white;
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: InkWell(
          onTap: () {
            setState(() {
              category = name;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Icon(icon, color: textColor, size: 22),
                const SizedBox(height: 4),
                Text(name, style: TextStyle(fontSize: 12, color: textColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // One big card in the "For You" row
  Widget buildHomeCard(Property property) {
    IconData heartIcon = Icons.favorite_border;
    if (property.saved) {
      heartIcon = Icons.favorite;
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(maintainState: false, builder: (context) => DetailPage(property: property)),
        );
      },
      child: Container(
        width: 236,
        margin: const EdgeInsets.only(right: 18, bottom: 24),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 18, offset: Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    property.photo1,
                    width: 212,
                    height: 190,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 6,
                  top: 6,
                  child: IconButton(
                    tooltip: "Save",
                    style: IconButton.styleFrom(backgroundColor: Colors.black38),
                    icon: Icon(heartIcon, color: Colors.white, size: 20),
                    onPressed: () {
                      setState(() {
                        property.saved = !property.saved;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              property.name,
              style: const TextStyle(
                fontFamily: "Syne",
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: navy,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: totalPink),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    property.area,
                    style: const TextStyle(fontSize: 12, color: textGrey),
                  ),
                ),
                const Icon(Icons.star, size: 14, color: starOrange),
                const SizedBox(width: 4),
                Text(
                  "${getMatchScore(property)}%",
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: navy),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              getPriceText(property),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: navy),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const BottomBar(selected: "Home"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Location and profile picture
                    Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Current Location",
                                style: TextStyle(
                                  fontFamily: "Syne",
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: navy,
                                ),
                              ),
                              Text(
                                "Kathmandu, Nepal",
                                style: TextStyle(fontSize: 12, color: textGrey),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(maintainState: false, builder: (context) => ProfilePage()),
                            );
                          },
                          child: const CircleAvatar(
                            radius: 22,
                            backgroundColor: softGrey,
                            child: Icon(Icons.person, color: navy),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      "Find Your Desired Home",
                      style: TextStyle(
                        fontFamily: "Syne",
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: navy,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Search box and filter button
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(maintainState: false, builder: (context) => ResultsPage()),
                              );
                            },
                            child: Container(
                              height: 52,
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                color: softGrey,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.search, color: navy, size: 20),
                                  SizedBox(width: 10),
                                  Text(
                                    "Where do you want to live?",
                                    style: TextStyle(fontSize: 13, color: textGrey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          tooltip: "My lifestyle profile",
                          style: IconButton.styleFrom(
                            backgroundColor: navy,
                            fixedSize: const Size(52, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.tune, color: Colors.white),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(maintainState: false, builder: (context) => ProfilePage()),
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      "Categories",
                      style: TextStyle(
                        fontFamily: "Syne",
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: navy,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    buildCategory("All", Icons.home_work),
                    buildCategory("Commute", Icons.directions_bus),
                    buildCategory("Gym", Icons.fitness_center),
                    buildCategory("Shops", Icons.shopping_bag),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "For You",
                            style: TextStyle(
                              fontFamily: "Syne",
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: navy,
                            ),
                          ),
                          Text(
                            "Homes that fit your lifestyle",
                            style: TextStyle(fontSize: 12, color: textGrey),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(maintainState: false, builder: (context) => ResultsPage()),
                        );
                      },
                      child: const Text(
                        "See All",
                        style: TextStyle(fontSize: 12, color: textGrey),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Cards that scroll sideways
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    // The best match comes first
                    if (isShown(getFirstHome())) buildHomeCard(getFirstHome()),
                    if (isShown(getMiddleHome())) buildHomeCard(getMiddleHome()),
                    if (isShown(getLastHome())) buildHomeCard(getLastHome()),
                    if (!isShown(patan) && !isShown(thamel) && !isShown(boudha))
                      const Text(
                        "No free homes here. Try another category.",
                        style: TextStyle(fontSize: 13, color: textGrey),
                      ),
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
