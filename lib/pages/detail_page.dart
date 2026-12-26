import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import 'booking_page.dart';
import 'compare_page.dart';
import 'my_bookings_page.dart';
import 'room_photo_page.dart';

class DetailPage extends StatefulWidget {
  final Property property;

  const DetailPage({super.key, required this.property});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  String visitDay = "16";

  // Open another page
  void openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  // The see-through white card used for every section
  Widget buildCard(Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white60,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white),
      ),
      child: child,
    );
  }

  Widget buildHeading(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: navy),
    );
  }

  // White button with an icon: Book, Photos, Compare
  Widget buildChip(String text, IconData icon, Widget page) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InkWell(
        onTap: () {
          openPage(page);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Icon(icon, size: 17, color: green),
              const SizedBox(width: 8),
              Text(
                text,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: navy),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // One score in the snapshot card
  Widget buildScore(String label, int score, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 19,
            backgroundColor: Colors.white,
            child: Icon(icon, size: 18, color: green),
          ),
          const SizedBox(height: 8),
          Text(
            "$score",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: navy),
          ),
          Text(label, style: const TextStyle(fontSize: 12, color: textGrey)),
        ],
      ),
    );
  }

  // One day in the "Visit This Home" card
  Widget buildDay(String day, String letter) {
    Color boxColor = Colors.white70;
    Color textColor = navy;
    if (visitDay == day) {
      boxColor = green;
      textColor = Colors.white;
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: InkWell(
          onTap: () {
            setState(() {
              visitDay = day;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white),
            ),
            child: Column(
              children: [
                Text(
                  day,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: textColor),
                ),
                Text(letter, style: TextStyle(fontSize: 11, color: textColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // One round photo in the "Nearby Places" card
  Widget buildPlace(String name, String distance, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: navy,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: navy),
          ),
          Text(distance, style: const TextStyle(fontSize: 12, color: green)),
        ],
      ),
    );
  }

  // One line in the "Why This Score" card
  Widget buildReason(String text, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.white,
            child: Icon(icon, size: 15, color: green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 13, color: navy)),
          ),
          Text(label, style: const TextStyle(fontSize: 12, color: textGrey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Property property = widget.property;
    int monthlyTotal = property.rent + property.transportFare;

    String bookingText = "No booking for this home yet.";
    if (bookedHome == property) {
      bookingText = "Booked from $bookedMoveIn for $bookedStay.";
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Mint background that gets darker at the bottom
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.65, 1],
            colors: [mintLight, mintDark],
          ),
        ),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              // Photo at the top
              Image.asset(
                property.photo1,
                width: double.infinity,
                height: 400,
                fit: BoxFit.cover,
              ),

              // Fades the bottom of the photo into the mint colour
              Container(
                height: 401,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.35, 0.72, 1],
                    colors: [Color(0x00F1FAF6), Color(0xCCF1FAF6), mintLight],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back and photos buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          tooltip: "Back",
                          style: IconButton.styleFrom(backgroundColor: Colors.black45),
                          icon: const Icon(Icons.chevron_left, color: Colors.white),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                        IconButton(
                          tooltip: "Photos",
                          style: IconButton.styleFrom(backgroundColor: Colors.black45),
                          icon: const Icon(Icons.photo_library_outlined, color: Colors.white),
                          onPressed: () {
                            openPage(RoomPhotoPage(property: property));
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 150),

                    // Name and match label
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            property.name,
                            style: const TextStyle(
                              fontSize: 25,
                              height: 1.2,
                              fontWeight: FontWeight.w700,
                              color: navy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.trending_up, size: 16, color: green),
                              const SizedBox(width: 6),
                              Text(
                                "${getMatchScore(property)}% match",
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: green,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 18, color: textGrey),
                        const SizedBox(width: 6),
                        Text(
                          "${property.area}, Kathmandu Valley",
                          style: const TextStyle(fontSize: 14, color: textGrey),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: mintChip,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: green),
                      ),
                      child: Text(
                        stayType.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 11,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF04533B),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          buildChip("Book", Icons.edit_calendar, BookingPage(property: property)),
                          buildChip("Photos", Icons.visibility_outlined, RoomPhotoPage(property: property)),
                          buildChip("Compare", Icons.compare_arrows, ComparePage()),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Score for each part of the user's lifestyle
                    buildCard(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildHeading("Match Snapshot"),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              buildScore("Budget", getBudgetScore(property), Icons.wallet),
                              buildScore("Commute", getCommuteScore(property), Icons.directions_bus),
                              buildScore("Gym", property.gymScore, Icons.fitness_center),
                              buildScore("Shops", property.shopsScore, Icons.shopping_bag_outlined),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Row(
                      children: [
                        Expanded(child: buildHeading("Your Booking")),
                        TextButton(
                          onPressed: () {
                            openPage(MyBookingsPage());
                          },
                          child: const Text(
                            "View all",
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: green),
                          ),
                        ),
                      ],
                    ),

                    buildCard(
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, color: textGrey, size: 20),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              bookingText,
                              style: const TextStyle(fontSize: 13, color: textGrey),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Choose a day to visit
                    buildCard(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(child: buildHeading("Visit This Home")),
                              Text(
                                "$visitDay January",
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: green,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              buildDay("16", "S"),
                              buildDay("17", "S"),
                              buildDay("18", "M"),
                              buildDay("19", "T"),
                              buildDay("20", "W"),
                              buildDay("21", "T"),
                            ],
                          ),
                        ],
                      ),
                    ),

                    buildCard(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildHeading("Nearby Places"),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              buildPlace("College", "${property.commuteMinutes} min", Icons.school),
                              buildPlace("Gym", property.gymDistance, Icons.fitness_center),
                              buildPlace("Shops", "${property.shopsScore} / 100", Icons.storefront),
                            ],
                          ),
                        ],
                      ),
                    ),

                    buildCard(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildHeading("Why This Score"),
                          buildReason(property.goodPoint1, "Good", Icons.favorite_border),
                          buildReason(property.goodPoint2, "Good", Icons.favorite_border),
                          buildReason(property.badPoint, "Check", Icons.info_outline),
                        ],
                      ),
                    ),

                    // Monthly cost and the green button
                    buildCard(
                      Column(
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 24,
                                backgroundColor: mintChip,
                                child: Icon(Icons.home, color: green),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildHeading("NPR $monthlyTotal / month"),
                                    Text(
                                      "Rent ${property.rent} + transport ${property.transportFare}",
                                      style: const TextStyle(fontSize: 12, color: textGrey),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                openPage(BookingPage(property: property));
                              },
                              child: const Text(
                                "Book Now",
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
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
