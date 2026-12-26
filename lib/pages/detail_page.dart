import 'package:material_ui/material_ui.dart';
import '../property.dart';

class DetailPage extends StatelessWidget {
  final Property property;
  final int match;
  final int budgetScore;
  final int commuteScore;

  const DetailPage({
    super.key,
    required this.property,
    required this.match,
    required this.budgetScore,
    required this.commuteScore,
  });

  // One row: label, bar, number
  Widget buildScoreRow(String label, int score) {
    Color barColor = Colors.teal;
    if (score < 50) {
      barColor = Colors.red;
    } else if (score < 80) {
      barColor = Colors.orange;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(label),
          ),

          Expanded(
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 8,
              color: barColor,
              backgroundColor: Colors.grey.shade300,
            ),
          ),

          const SizedBox(width: 10),

          Text(
            "$score",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int monthlyTotal = property.rent + property.transportFare;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Details"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.apartment,
              size: 80,
              color: Colors.teal,
            ),

            Text(
              property.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text("NPR ${property.rent} / month"),

            const SizedBox(height: 10),

            Text(
              "$match% match",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),

            const SizedBox(height: 20),

            // Score breakdown
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    buildScoreRow("Budget", budgetScore),
                    buildScoreRow("Commute", commuteScore),
                    buildScoreRow("Transport", property.transportScore),
                    buildScoreRow("Gym", property.gymScore),
                    buildScoreRow("Shops", property.shopsScore),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Reasons for and against
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Why this score",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(),
                    Text(
                      property.goodPoints,
                      style: const TextStyle(color: Colors.teal),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      property.badPoints,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Total monthly cost
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text("Rent: NPR ${property.rent}"),
                    const Divider(),
                    Text("Transport fares: NPR ${property.transportFare}"),
                    const Divider(),
                    Text(
                      "Total per month: NPR $monthlyTotal",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
