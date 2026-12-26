import 'package:material_ui/material_ui.dart';
import '../property.dart';

class ComparePage extends StatelessWidget {
  final Property propertyA;
  final Property propertyB;
  final int matchA;
  final int matchB;

  const ComparePage({
    super.key,
    required this.propertyA,
    required this.propertyB,
    required this.matchA,
    required this.matchB,
  });

  // One row of the table: label, value for A, value for B
  Widget buildCompareRow(String label, String valueA, String valueB) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(label),
          ),
          SizedBox(
            width: 80,
            child: Text(valueA, textAlign: TextAlign.right),
          ),
          SizedBox(
            width: 80,
            child: Text(valueB, textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalA = propertyA.rent + propertyA.transportFare;
    int totalB = propertyB.rent + propertyB.transportFare;

    // Hours = round trip x 22 study days, changed from minutes to hours
    int hoursA = propertyA.commuteMinutes * 2 * 22 ~/ 60;
    int hoursB = propertyB.commuteMinutes * 2 * 22 ~/ 60;

    int moneyDifference = totalB - totalA;
    int hoursSaved = hoursA - hoursB;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Compare Homes"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Cheaper isn't always better value",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    buildCompareRow("", "A", "B"),
                    buildCompareRow("Area", propertyA.area, propertyB.area),
                    const Divider(),
                    buildCompareRow("Match", "$matchA%", "$matchB%"),
                    buildCompareRow(
                      "Rent",
                      "${propertyA.rent}",
                      "${propertyB.rent}",
                    ),
                    buildCompareRow(
                      "Transport fares",
                      "${propertyA.transportFare}",
                      "${propertyB.transportFare}",
                    ),
                    const Divider(),
                    buildCompareRow("Money (NPR)", "$totalA", "$totalB"),
                    buildCompareRow(
                      "Hours travelling",
                      "≈ $hoursA h",
                      "≈ $hoursB h",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              color: Colors.teal,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  "B costs about NPR $moneyDifference more per month "
                  "but gives back about $hoursSaved hours of travel.",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
