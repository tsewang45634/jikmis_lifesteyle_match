import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../property.dart';

// Shows which facts are verified, estimated or unknown.
// Used on the phone and on the PC website.
class FactsCard extends StatelessWidget {
  final Property property;
  final Color mainColor;

  const FactsCard({super.key, required this.property, required this.mainColor});

  Widget buildFact(String text, String status) {
    IconData icon = Icons.schedule;
    if (status == "Verified" || status == "Guest confirmed") {
      icon = Icons.verified;
    } else if (status == "Unknown" || status == "Not checked" || status == "Guest disagreed") {
      icon = Icons.help_outline;
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: mainColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 13, color: navy)),
          ),
          const SizedBox(width: 8),
          Text(status, style: const TextStyle(fontSize: 12, color: textGrey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String ratingText = "No guest reviews yet";
    if (property.rating > 0) {
      ratingText = "Guest review: ${property.rating} out of 5 stars";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Can I Trust This?",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: navy),
        ),
        buildFact("Rent NPR ${property.rent} and photos", getVerifiedText(property)),
        buildFact(getCommuteText(property), getCommuteStatus(property)),
        buildFact("Bus stop ${property.busStopDistance} away", "Estimated"),
        buildFact("Gym ${property.gymDistance} away", "Estimated"),
        buildFact(getParkingText(property), getParkingStatus(property)),
        const SizedBox(height: 12),
        Text(ratingText, style: const TextStyle(fontSize: 12, color: textGrey)),
      ],
    );
  }
}
