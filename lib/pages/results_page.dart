import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/bottom_bar.dart';
import '../widgets/page_title.dart';
import 'compare_page.dart';
import 'detail_page.dart';
import 'profile_page.dart';

class ResultsPage extends StatefulWidget {
  const ResultsPage({super.key});

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  String searchText = "";

  // True if the home's name has the letters the user typed
  bool isFound(Property property) {
    return property.name.toLowerCase().contains(searchText.toLowerCase());
  }

  // True if the home is found and fits the user's limits
  bool isMatch(Property property) {
    return isFound(property) && getHiddenReason(property) == "";
  }

  // One line for a home that is not in the matches
  Widget buildHiddenHome(Property property) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 16, color: textGrey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              "${property.name}: ${getHiddenReason(property)}",
              style: const TextStyle(fontSize: 13, color: textGrey),
            ),
          ),
        ],
      ),
    );
  }

  // One card for one home
  Widget buildPropertyCard(Property property) {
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
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 18, offset: Offset(0, 6)),
          ],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    property.photo1,
                    width: double.infinity,
                    height: 170,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: navy,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: starOrange),
                        const SizedBox(width: 4),
                        Text(
                          "${getMatchScore(property)}% match",
                          style: const TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ],
                    ),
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
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                        Text(
                          getTopReason(property),
                          style: const TextStyle(fontSize: 12, color: textGrey),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "NPR ${getPrice(property)}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),
                  Text(
                    getPriceUnit(property),
                    style: const TextStyle(fontSize: 12, color: textGrey),
                  ),
                ],
              ),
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
      bottomNavigationBar: const BottomBar(selected: "Matches"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const PageTitle(title: "Your Matches"),

              const SizedBox(height: 14),

              // Search field and filter button
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      style: const TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: "Search an area, like Patan",
                        hintStyle: const TextStyle(fontSize: 13, color: textGrey),
                        prefixIcon: const Icon(Icons.search, color: navy, size: 20),
                        filled: true,
                        fillColor: softGrey,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchText = value;
                        });
                      },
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

              const SizedBox(height: 14),

              Text(
                "$stayType · NPR $budget to $maxBudget",
                style: const TextStyle(fontSize: 13, color: textGrey),
              ),

              const SizedBox(height: 14),

              // The best match comes first
              if (isMatch(getFirstHome())) buildPropertyCard(getFirstHome()),
              if (isMatch(getMiddleHome())) buildPropertyCard(getMiddleHome()),
              if (isMatch(getLastHome())) buildPropertyCard(getLastHome()),

              // Homes that don't fit, with the reason
              if (isFound(patan) && !isMatch(patan)) buildHiddenHome(patan),
              if (isFound(thamel) && !isMatch(thamel)) buildHiddenHome(thamel),
              if (isFound(boudha) && !isMatch(boudha)) buildHiddenHome(boudha),

              if (!isFound(patan) && !isFound(thamel) && !isFound(boudha))
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Text("No homes found. Try Patan, Thamel or Boudha."),
                ),

              // Compare button
              SizedBox(
                width: double.infinity,
                height: 56,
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
                      MaterialPageRoute(maintainState: false, builder: (context) => ComparePage()),
                    );
                  },
                  child: const Text(
                    "Compare Homes",
                    style: TextStyle(fontFamily: "Syne", fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
