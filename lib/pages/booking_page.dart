import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../booking_actions.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/page_title.dart';
import '../widgets/small_home_card.dart';
import 'my_bookings_page.dart';

class BookingPage extends StatefulWidget {
  final Property property;

  const BookingPage({super.key, required this.property});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String moveIn = "1 Feb 2027";
  String stay = getFirstStay();
  String people = "1 person";
  String parking = "No parking";
  String payment = "eSewa";

  // Save the booking and show it
  void confirmBooking() {
    setState(() {
      bookHome(widget.property, moveIn, stay, people, payment);
    });

    Navigator.push(
      context,
      MaterialPageRoute(maintainState: false, builder: (context) => MyBookingsPage()),
    );
  }

  InputDecoration buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: textGrey, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE3E5EE)),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  // One payment button
  Widget buildPayment(String name, IconData icon) {
    Color boxColor = softGrey;
    Color textColor = navy;
    if (payment == name) {
      boxColor = navy;
      textColor = Colors.white;
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: InkWell(
          onTap: () {
            setState(() {
              payment = name;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Icon(icon, color: textColor),
                const SizedBox(height: 6),
                Text(name, style: TextStyle(fontSize: 12, color: textColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int stayPrice = getStayPrice(widget.property, stay);
    int deposit = getDeposit(stay);
    int total = stayPrice + deposit;
    String problem = getBookingProblem(widget.property);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageTitle(title: "Booking Form"),

              const SizedBox(height: 16),

              SmallHomeCard(
                property: widget.property,
                label: "${getMatchScore(widget.property)}% match",
              ),

              const SizedBox(height: 28),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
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
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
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
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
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
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      value: parking,
                      decoration: buildDecoration("Parking"),
                      items: const [
                        DropdownMenuItem(value: "No parking", child: Text("No parking")),
                        DropdownMenuItem(value: "Bike", child: Text("Bike")),
                        DropdownMenuItem(value: "Car", child: Text("Car")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          parking = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),

              if (parking != "No parking" && widget.property.parking != "Yes")
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    "${getParkingText(widget.property)} for this home. Ask before you book.",
                    style: const TextStyle(fontSize: 13, color: totalPink),
                  ),
                ),

              const SizedBox(height: 30),

              const Text(
                "Payment method",
                style: TextStyle(
                  fontFamily: "Syne",
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: navy,
                ),
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  buildPayment("eSewa", Icons.account_balance_wallet),
                  buildPayment("Khalti", Icons.phone_android),
                  buildPayment("Bank", Icons.account_balance),
                  buildPayment("Cash", Icons.payments),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                "Stay NPR $stayPrice + deposit NPR $deposit",
                style: const TextStyle(fontSize: 13, color: navy),
              ),

              const Text(
                "Demo app: no real payment is taken.",
                style: TextStyle(fontSize: 12, color: textGrey),
              ),
            ],
          ),
        ),
      ),

      // Total and confirm button stay at the bottom
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Total", style: TextStyle(fontSize: 12, color: textGrey)),
                    Text(
                      "NPR $total",
                      style: const TextStyle(
                        fontFamily: "Syne",
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: totalPink,
                      ),
                    ),
                  ],
                ),
              ),
              if (problem != "")
                Text(problem, style: const TextStyle(fontSize: 14, color: totalPink)),
              if (problem == "")
                SizedBox(
                  width: 150,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: confirmBooking,
                    child: const Text(
                      "Confirm",
                      style: TextStyle(fontFamily: "Syne", fontSize: 16, fontWeight: FontWeight.w600),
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
