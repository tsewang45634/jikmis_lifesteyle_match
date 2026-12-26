import 'package:material_ui/material_ui.dart';
import '../match_score.dart';
import '../my_data.dart';

// Boudha (A) next to Patan (B). Used on the phone and on the PC website.
class CompareTable extends StatelessWidget {
  final Color darkColor;

  const CompareTable({super.key, required this.darkColor});

  // One row of the table: label, value for A, value for B
  Widget buildCompareRow(String label, String valueA, String valueB) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 13)),
          ),
          SizedBox(
            width: 80,
            child: Text(
              valueA,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(
            width: 80,
            child: Text(
              valueB,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalA = boudha.rent + boudha.transportFare;
    int totalB = patan.rent + patan.transportFare;

    // Hours = round trip x 22 study days, changed from minutes to hours
    int hoursA = boudha.commuteMinutes * 2 * 22 ~/ 60;
    int hoursB = patan.commuteMinutes * 2 * 22 ~/ 60;

    int moneyDifference = totalB - totalA;
    int hoursSaved = hoursA - hoursB;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 18, offset: Offset(0, 6)),
            ],
          ),
          child: Column(
            children: [
              buildCompareRow("Area", boudha.area, patan.area),
              const Divider(),
              buildCompareRow("Match", "${getMatchScore(boudha)}%", "${getMatchScore(patan)}%"),
              buildCompareRow("Rent", "${boudha.rent}", "${patan.rent}"),
              buildCompareRow(
                "Transport fares",
                "${boudha.transportFare}",
                "${patan.transportFare}",
              ),
              const Divider(),
              buildCompareRow("Total (NPR)", "$totalA", "$totalB"),
              buildCompareRow("Hours travelling", "$hoursA h", "$hoursB h"),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: darkColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            "Patan costs about NPR $moneyDifference more per month "
            "but gives back about $hoursSaved hours of travel.",
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
      ],
    );
  }
}
