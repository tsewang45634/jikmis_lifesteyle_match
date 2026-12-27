import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../booking_actions.dart';
import '../my_data.dart';
import '../property.dart';

// The user's bookings, visits and reviews.
// Used on the phone and on the PC website.
class BookingPanel extends StatefulWidget {
  final Color darkColor;

  const BookingPanel({super.key, required this.darkColor});

  @override
  State<BookingPanel> createState() => _BookingPanelState();
}

class _BookingPanelState extends State<BookingPanel> {
  bool hasBooking(Property property) {
    return property.status == "Booked" || property.status == "Staying";
  }

  Widget buildCard(Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 16, offset: Offset(0, 5)),
        ],
      ),
      child: child,
    );
  }

  // Photo, name, small text and a dark label
  Widget buildTopRow(Property property, String text, String label) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(property.photo1, width: 64, height: 64, fit: BoxFit.cover),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                property.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: widget.darkColor,
                ),
              ),
              Text(text, style: const TextStyle(fontSize: 12, color: textGrey)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: widget.darkColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(label, style: const TextStyle(fontSize: 11, color: Colors.white)),
        ),
      ],
    );
  }

  Widget buildReceiptRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 13, color: textGrey)),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: widget.darkColor,
            ),
          ),
        ],
      ),
    );
  }

  // Booking with its receipt
  Widget buildBooking(Property property) {
    String paidText = "Pay at check-in";
    if (property.isPaid) {
      paidText = "Paid (demo)";
    }

    return buildCard(
      Column(
        children: [
          buildTopRow(
            property,
            "Move in ${property.moveIn}, ${property.stay}, ${property.people}",
            property.status,
          ),
          const Divider(height: 26),
          buildReceiptRow("Stay", "NPR ${property.stayPrice}"),
          buildReceiptRow("Deposit (returned later)", "NPR ${property.deposit}"),
          buildReceiptRow("Total", "NPR ${property.stayPrice + property.deposit}"),
          buildReceiptRow("Payment: ${property.payment}", paidText),
          if (property.status == "Booked")
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    cancelBooking(property);
                  });
                },
                child: const Text("Cancel Booking", style: TextStyle(color: totalPink)),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildVisit(Property property) {
    String text = "The owner will answer soon.";
    if (property.visitStatus == "Accepted") {
      text = "The owner is waiting for you.";
    } else if (property.visitStatus == "Declined") {
      text = "Please choose another day.";
    }

    return buildCard(
      buildTopRow(property, "${property.visitDay} January. $text", property.visitStatus),
    );
  }

  // One star of the review
  Widget buildStar(Property property, int number) {
    IconData icon = Icons.star_border;
    if (number <= property.rating) {
      icon = Icons.star;
    }

    return IconButton(
      tooltip: "$number stars",
      icon: Icon(icon, color: starOrange),
      onPressed: () {
        setState(() {
          property.rating = number;
        });
      },
    );
  }

  Widget buildReview(Property property) {
    return buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTopRow(property, "How was your stay?", "Review"),
          const SizedBox(height: 8),
          Row(
            children: [
              buildStar(property, 1),
              buildStar(property, 2),
              buildStar(property, 3),
              buildStar(property, 4),
              buildStar(property, 5),
            ],
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: property.travelTimeRight,
            decoration: InputDecoration(
              labelText: "Was the travel time right?",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
            items: const [
              DropdownMenuItem(value: "Yes", child: Text("Yes")),
              DropdownMenuItem(value: "No", child: Text("No")),
              DropdownMenuItem(value: "Not sure", child: Text("Not sure")),
            ],
            onChanged: (value) {
              setState(() {
                property.travelTimeRight = value!;
              });
            },
          ),
          const SizedBox(height: 12),
          if (property.rating > 0)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.darkColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  property.canReview = false;
                });
              },
              child: const Text("Send Review"),
            ),
        ],
      ),
    );
  }

  Widget buildHeading(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Text(
        text,
        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: widget.darkColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!hasBooking(patan) && !hasBooking(thamel) && !hasBooking(boudha))
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              "No booking yet. Open a home and tap Book Now.",
              style: TextStyle(fontSize: 13, color: textGrey),
            ),
          ),
        if (hasBooking(patan)) buildBooking(patan),
        if (hasBooking(thamel)) buildBooking(thamel),
        if (hasBooking(boudha)) buildBooking(boudha),

        if (patan.canReview || thamel.canReview || boudha.canReview) buildHeading("Reviews"),
        if (patan.canReview) buildReview(patan),
        if (thamel.canReview) buildReview(thamel),
        if (boudha.canReview) buildReview(boudha),

        buildHeading("Visits"),
        if (patan.visitStatus == "" && thamel.visitStatus == "" && boudha.visitStatus == "")
          const Text(
            "No visits yet. Open a home and choose a day.",
            style: TextStyle(fontSize: 13, color: textGrey),
          ),
        if (patan.visitStatus != "") buildVisit(patan),
        if (thamel.visitStatus != "") buildVisit(thamel),
        if (boudha.visitStatus != "") buildVisit(boudha),
      ],
    );
  }
}
