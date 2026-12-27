import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../booking_actions.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/facts_card.dart';
import '../widgets/visit_card.dart';
import '../widgets/web_frame.dart';
import 'web_saved_page.dart';

class WebDetailPage extends StatefulWidget {
  final Property property;

  const WebDetailPage({super.key, required this.property});

  @override
  State<WebDetailPage> createState() => _WebDetailPageState();
}

class _WebDetailPageState extends State<WebDetailPage> {
  int photoNumber = 1;
  String moveIn = "1 Feb 2027";
  String stay = getFirstStay();
  String people = "1 person";
  String payment = "eSewa";

  // Path of the photo with this number
  String getPhoto(int number) {
    if (number == 1) {
      return widget.property.photo1;
    } else if (number == 2) {
      return widget.property.photo2;
    } else {
      return widget.property.photo3;
    }
  }

  // Save the booking and show it
  void confirmBooking() {
    setState(() {
      bookHome(widget.property, moveIn, stay, people, payment);
    });

    Navigator.push(
      context,
      MaterialPageRoute(maintainState: false, builder: (context) => WebSavedPage()),
    );
  }

  InputDecoration buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 13, color: webGrey),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  Widget buildSmallPhoto(int number) {
    Color borderColor = Colors.transparent;
    if (photoNumber == number) {
      borderColor = brown;
    }

    return InkWell(
      onTap: () {
        setState(() {
          photoNumber = number;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(getPhoto(number), width: 74, height: 74, fit: BoxFit.cover),
        ),
      ),
    );
  }

  // One row: label, bar, number
  Widget buildScoreRow(String label, int score) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          SizedBox(
            width: 86,
            child: Text(label, style: const TextStyle(fontSize: 13, color: charcoal)),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 6,
              color: brown,
              backgroundColor: creamDark,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 28,
            child: Text(
              "$score",
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildReason(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: brown),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 13, color: charcoal)),
          ),
        ],
      ),
    );
  }

  Widget buildWhiteBox(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }

  // Booking form on the right side
  Widget buildBookingCard() {
    int stayPrice = getStayPrice(widget.property, stay);
    int deposit = getDeposit(stay);
    int total = stayPrice + deposit;
    String problem = getBookingProblem(widget.property);

    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Book This Home",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: charcoal),
          ),

          const SizedBox(height: 18),

          DropdownButtonFormField<String>(
            value: moveIn,
            decoration: buildDecoration("Move in"),
            items: const [
              DropdownMenuItem(value: "1 Feb 2027", child: Text("1 Feb 2027")),
              DropdownMenuItem(value: "15 Feb 2027", child: Text("15 Feb 2027")),
              DropdownMenuItem(value: "1 Mar 2027", child: Text("1 Mar 2027")),
            ],
            onChanged: (value) {
              setState(() {
                moveIn = value!;
              });
            },
          ),

          const SizedBox(height: 14),

          DropdownButtonFormField<String>(
            value: stay,
            decoration: buildDecoration("Stay"),
            items: [
              if (stayType == "Short stay")
                const DropdownMenuItem(value: "3 nights", child: Text("3 nights")),
              if (stayType == "Short stay")
                const DropdownMenuItem(value: "7 nights", child: Text("7 nights")),
              if (stayType == "Monthly rental")
                const DropdownMenuItem(value: "1 month", child: Text("1 month")),
              if (stayType == "Monthly rental")
                const DropdownMenuItem(value: "3 months", child: Text("3 months")),
              if (stayType == "Monthly rental")
                const DropdownMenuItem(value: "6 months", child: Text("6 months")),
            ],
            onChanged: (value) {
              setState(() {
                stay = value!;
              });
            },
          ),

          const SizedBox(height: 14),

          DropdownButtonFormField<String>(
            value: people,
            decoration: buildDecoration("People"),
            items: const [
              DropdownMenuItem(value: "1 person", child: Text("1 person")),
              DropdownMenuItem(value: "2 people", child: Text("2 people")),
              DropdownMenuItem(value: "3 people", child: Text("3 people")),
            ],
            onChanged: (value) {
              setState(() {
                people = value!;
              });
            },
          ),

          const SizedBox(height: 14),

          DropdownButtonFormField<String>(
            value: payment,
            decoration: buildDecoration("Payment"),
            items: const [
              DropdownMenuItem(value: "eSewa", child: Text("eSewa")),
              DropdownMenuItem(value: "Khalti", child: Text("Khalti")),
              DropdownMenuItem(value: "Bank", child: Text("Bank")),
              DropdownMenuItem(value: "Cash", child: Text("Cash")),
            ],
            onChanged: (value) {
              setState(() {
                payment = value!;
              });
            },
          ),

          const SizedBox(height: 18),

          const Text("Total", style: TextStyle(fontSize: 12, color: webGrey)),
          Text(
            "NPR $total",
            style: const TextStyle(fontFamily: "Marcellus", fontSize: 28, color: brown),
          ),
          Text(
            "Stay NPR $stayPrice + deposit NPR $deposit",
            style: const TextStyle(fontSize: 11, color: webGrey),
          ),
          const Text(
            "Demo: no real payment is taken.",
            style: TextStyle(fontSize: 11, color: webGrey),
          ),

          const SizedBox(height: 14),

          if (problem != "")
            Text(problem, style: const TextStyle(fontSize: 14, color: brown)),
          if (problem == "")
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: charcoal,
                  foregroundColor: Colors.white,
                ),
                onPressed: confirmBooking,
                child: const Text("Book Now"),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Property property = widget.property;

    return WebFrame(
      selected: "Details",
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 14, bottom: 30),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Big photo and small photos
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.asset(
                      getPhoto(photoNumber),
                      width: double.infinity,
                      height: 410,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      buildSmallPhoto(1),
                      buildSmallPhoto(2),
                      buildSmallPhoto(3),
                    ],
                  ),
                  const SizedBox(height: 20),
                  buildWhiteBox(VisitCard(property: property, mainColor: brown)),
                ],
              ),
            ),

            const SizedBox(width: 28),

            // Name, scores and reasons
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, size: 16, color: charcoal),
                    label: const Text("Back", style: TextStyle(color: charcoal)),
                  ),
                  Text(
                    property.name,
                    style: const TextStyle(
                      fontFamily: "Marcellus",
                      fontSize: 34,
                      height: 1.15,
                      color: charcoal,
                    ),
                  ),
                  Text(
                    "${getMatchScore(property)}% match",
                    style: const TextStyle(fontFamily: "Marcellus", fontSize: 30, color: brown),
                  ),
                  Text(
                    "Rent NPR ${property.rent} + travel NPR ${getFare(property, destination)} per month",
                    style: const TextStyle(fontSize: 12, color: webGrey),
                  ),
                  const SizedBox(height: 22),
                  buildScoreRow("Budget", getBudgetScore(property)),
                  buildScoreRow("Commute", getCommuteScore(property)),
                  buildScoreRow("Transport", property.transportScore),
                  buildScoreRow("Gym", property.gymScore),
                  buildScoreRow("Shops", property.shopsScore),
                  const SizedBox(height: 8),
                  buildReason(
                    "${getLabel(getCommuteScore(property))}: ${getCommuteText(property)}",
                    Icons.schedule,
                  ),
                  buildReason(
                    "${getLabel(getBudgetScore(property))}: ${getBudgetText(property)}",
                    Icons.wallet,
                  ),
                  buildReason(
                    "${getParkingLabel(property)}: ${getParkingText(property)}",
                    Icons.local_parking,
                  ),
                  const SizedBox(height: 14),
                  buildWhiteBox(FactsCard(property: property, mainColor: brown)),
                ],
              ),
            ),

            const SizedBox(width: 28),

            buildBookingCard(),
          ],
        ),
      ),
    );
  }
}
