import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../property.dart';

// Choose a day and ask the owner for a visit.
// Used on the phone and on the PC website.
class VisitCard extends StatefulWidget {
  final Property property;
  final Color mainColor;

  const VisitCard({super.key, required this.property, required this.mainColor});

  @override
  State<VisitCard> createState() => _VisitCardState();
}

class _VisitCardState extends State<VisitCard> {
  String visitDay = "16";

  // Send the request. The owner answers it on the Manage page.
  void requestVisit() {
    setState(() {
      widget.property.visitDay = visitDay;
      widget.property.visitStatus = "Requested";
    });
  }

  Widget buildDay(String day, String letter) {
    Color boxColor = Colors.white70;
    Color textColor = navy;
    if (visitDay == day) {
      boxColor = widget.mainColor;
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

  @override
  Widget build(BuildContext context) {
    Property property = widget.property;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                "Visit This Home",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: navy),
              ),
            ),
            Text(
              "$visitDay January",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: widget.mainColor,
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
        const SizedBox(height: 12),
        if (property.visitStatus != "")
          Text(
            "Your visit on ${property.visitDay} January: ${property.visitStatus}",
            style: const TextStyle(fontSize: 13, color: textGrey),
          ),
        TextButton(
          onPressed: requestVisit,
          child: Text(
            "Request Visit",
            style: TextStyle(fontWeight: FontWeight.w600, color: widget.mainColor),
          ),
        ),
      ],
    );
  }
}
