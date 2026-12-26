import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/bottom_bar.dart';
import '../widgets/page_title.dart';
import '../widgets/small_home_card.dart';
import 'detail_page.dart';

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  Widget buildHeading(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: "Syne",
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: navy,
      ),
    );
  }

  // One saved home with a heart to remove it
  Widget buildSavedHome(Property property) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(property: property)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 16, offset: Offset(0, 5)),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(property.photo1, width: 72, height: 72, fit: BoxFit.cover),
            ),
            const SizedBox(width: 14),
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
                  Text(
                    "NPR ${property.rent} per month",
                    style: const TextStyle(fontSize: 12, color: textGrey),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: starOrange),
                      const SizedBox(width: 4),
                      Text(
                        "${getMatchScore(property)}% match",
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: navy),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: "Remove",
              style: IconButton.styleFrom(
                backgroundColor: navy,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.favorite, color: Colors.white, size: 18),
              onPressed: () {
                setState(() {
                  property.saved = false;
                });
              },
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
      bottomNavigationBar: const BottomBar(selected: "Bookings"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageTitle(title: "Recent Booking"),

              const SizedBox(height: 16),

              if (bookedHome == null)
                const Text(
                  "No booking yet. Open a home and tap Book Now.",
                  style: TextStyle(fontSize: 13, color: textGrey),
                ),

              if (bookedHome != null)
                SmallHomeCard(property: bookedHome!, label: "Booked"),

              if (bookedHome != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    "Move in $bookedMoveIn, stay $bookedStay",
                    style: const TextStyle(fontSize: 13, color: textGrey),
                  ),
                ),

              const SizedBox(height: 28),

              buildHeading("Saved Homes"),

              const SizedBox(height: 14),

              if (patan.saved) buildSavedHome(patan),
              if (thamel.saved) buildSavedHome(thamel),
              if (boudha.saved) buildSavedHome(boudha),

              if (!patan.saved && !thamel.saved && !boudha.saved)
                const Text(
                  "Tap the heart on a home to save it here.",
                  style: TextStyle(fontSize: 13, color: textGrey),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
