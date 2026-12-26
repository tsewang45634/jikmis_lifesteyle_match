import 'package:material_ui/material_ui.dart';
import '../property.dart';
import 'detail_page.dart';
import 'compare_page.dart';

class ResultsPage extends StatelessWidget {
  final int budget;
  final String stayType;
  final String commutePriority;
  final String budgetPriority;
  final String needGym;

  const ResultsPage({
    super.key,
    required this.budget,
    required this.stayType,
    required this.commutePriority,
    required this.budgetPriority,
    required this.needGym,
  });

  // Change High / Medium / Low into a number
  int getWeight(String priority) {
    if (priority == "High") {
      return 3;
    } else if (priority == "Medium") {
      return 2;
    } else {
      return 1;
    }
  }

  // Full marks if rent is inside budget, then lower as rent goes over
  int getBudgetScore(Property property) {
    if (property.rent <= budget) {
      return 100;
    }
    int score = 100 - (property.rent - budget) ~/ 50;
    if (score < 0) {
      score = 0;
    }
    return score;
  }

  // Full marks for 15 minutes or less, then lower for longer trips
  int getCommuteScore(Property property) {
    if (property.commuteMinutes <= 15) {
      return 100;
    }
    int score = 100 - (property.commuteMinutes - 15) * 2;
    if (score < 0) {
      score = 0;
    }
    return score;
  }

  // Match % = (weight x score) added together, divided by total weights
  int getMatchScore(Property property) {
    int budgetWeight = getWeight(budgetPriority);
    int commuteWeight = getWeight(commutePriority);
    int transportWeight = 1;
    int shopsWeight = 1;
    int gymWeight = 0;
    if (needGym == "Yes") {
      gymWeight = 2;
    }

    int total = getBudgetScore(property) * budgetWeight +
        getCommuteScore(property) * commuteWeight +
        property.transportScore * transportWeight +
        property.gymScore * gymWeight +
        property.shopsScore * shopsWeight;

    int allWeights =
        budgetWeight + commuteWeight + transportWeight + gymWeight + shopsWeight;

    return total ~/ allWeights;
  }

  // Green for good, orange for okay, red for poor
  Color getScoreColor(int score) {
    if (score >= 80) {
      return Colors.teal;
    } else if (score >= 60) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // One card for one home
  Widget buildPropertyCard(BuildContext context, Property property) {
    int match = getMatchScore(property);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(
                  Icons.apartment,
                  size: 40,
                  color: Colors.teal,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        property.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("NPR ${property.rent} / month"),
                    ],
                  ),
                ),

                Text(
                  "$match%",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: getScoreColor(match),
                  ),
                ),
              ],
            ),

            const Divider(),

            Text(property.goodPoints),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(
                        property: property,
                        match: match,
                        budgetScore: getBudgetScore(property),
                        commuteScore: getCommuteScore(property),
                      ),
                    ),
                  );
                },
                child: const Text("View Details"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Sample homes (illustrative figures from the proposal)
    Property patan = Property(
      name: "Room 2 · Patan",
      area: "Patan",
      rent: 22000,
      transportFare: 1200,
      commuteMinutes: 15,
      transportScore: 90,
      gymScore: 95,
      shopsScore: 80,
      goodPoints: "✓ ~15 min to college · ✓ Bus stop 200 m · ✓ Gym 300 m",
      badPoints: "✕ Higher rent",
    );

    Property thamel = Property(
      name: "Room 4 · Thamel",
      area: "Thamel",
      rent: 17000,
      transportFare: 2500,
      commuteMinutes: 35,
      transportScore: 70,
      gymScore: 98,
      shopsScore: 95,
      goodPoints: "✓ Low rent · ✓ Gym 150 m · ✓ Many shops",
      badPoints: "✕ ~35 min each way to college",
    );

    Property boudha = Property(
      name: "Apartment A · Boudha",
      area: "Boudha",
      rent: 18000,
      transportFare: 3500,
      commuteMinutes: 55,
      transportScore: 75,
      gymScore: 80,
      shopsScore: 90,
      goodPoints: "✓ Low rent · ✓ Gym & market nearby",
      badPoints: "✕ ~55 min each way to college",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Matches"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "$stayType · Budget NPR $budget",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            buildPropertyCard(context, patan),
            buildPropertyCard(context, thamel),
            buildPropertyCard(context, boudha),

            const SizedBox(height: 15),

            // Compare button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ComparePage(
                        propertyA: boudha,
                        propertyB: patan,
                        matchA: getMatchScore(boudha),
                        matchB: getMatchScore(patan),
                      ),
                    ),
                  );
                },
                child: const Text("Compare Boudha vs Patan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
