import 'package:material_ui/material_ui.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';

// Two homes side by side. Used on the phone and on the PC website.
class CompareTable extends StatefulWidget {
  final Color darkColor;

  const CompareTable({super.key, required this.darkColor});

  @override
  State<CompareTable> createState() => _CompareTableState();
}

class _CompareTableState extends State<CompareTable> {
  String areaA = boudha.area;
  String areaB = patan.area;

  InputDecoration buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  DropdownMenuItem<String> buildItem(Property property) {
    return DropdownMenuItem(
      value: property.area,
      child: Text(property.area, style: const TextStyle(fontSize: 13)),
    );
  }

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

  Widget buildWhiteCard(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 18, offset: Offset(0, 6)),
        ],
      ),
      child: child,
    );
  }

  // One sentence that compares money and time
  String getResultText(Property homeA, Property homeB) {
    if (homeA == homeB) {
      return "Choose two different homes to compare.";
    }

    // Call the home with the lower total "cheap" and the other one "costly"
    Property cheap = homeA;
    Property costly = homeB;
    if (getMonthlyTotal(homeB) < getMonthlyTotal(homeA)) {
      cheap = homeB;
      costly = homeA;
    }

    int money = getMonthlyTotal(costly) - getMonthlyTotal(cheap);
    int hours = getTravelHours(cheap) - getTravelHours(costly);

    if (hours > 0) {
      return "${costly.area} costs NPR $money more per month but saves about "
          "$hours hours of travel. That is NPR ${money ~/ hours} for each hour.";
    }
    return "${cheap.area} costs NPR $money less per month and the travel time "
        "is the same or shorter.";
  }

  @override
  Widget build(BuildContext context) {
    Property homeA = getHomeByArea(areaA);
    Property homeB = getHomeByArea(areaB);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                isExpanded: true,
                value: areaA,
                decoration: buildDecoration("First home"),
                items: [buildItem(patan), buildItem(thamel), buildItem(boudha)],
                onChanged: (value) {
                  setState(() {
                    areaA = value!;
                  });
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DropdownButtonFormField<String>(
                isExpanded: true,
                value: areaB,
                decoration: buildDecoration("Second home"),
                items: [buildItem(patan), buildItem(thamel), buildItem(boudha)],
                onChanged: (value) {
                  setState(() {
                    areaB = value!;
                  });
                },
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        buildWhiteCard(
          Column(
            children: [
              buildCompareRow("Area", homeA.area, homeB.area),
              const Divider(),
              buildCompareRow("Match", "${getMatchScore(homeA)}%", "${getMatchScore(homeB)}%"),
              buildCompareRow("Budget score", "${getBudgetScore(homeA)}", "${getBudgetScore(homeB)}"),
              buildCompareRow("Commute score", "${getCommuteScore(homeA)}", "${getCommuteScore(homeB)}"),
              buildCompareRow("Bus score", "${homeA.transportScore}", "${homeB.transportScore}"),
              buildCompareRow("Gym score", "${homeA.gymScore}", "${homeB.gymScore}"),
              buildCompareRow("Shops score", "${homeA.shopsScore}", "${homeB.shopsScore}"),
              buildCompareRow("Parking", homeA.parking, homeB.parking),
              const Divider(),
              buildCompareRow("Rent", "${homeA.rent}", "${homeB.rent}"),
              buildCompareRow(
                "Travel cost",
                "${getFare(homeA, destination)}",
                "${getFare(homeB, destination)}",
              ),
              buildCompareRow(
                "Total per month (NPR)",
                "${getMonthlyTotal(homeA)}",
                "${getMonthlyTotal(homeB)}",
              ),
              buildCompareRow(
                "Travel per month",
                "${getTravelHours(homeA)} h",
                "${getTravelHours(homeB)} h",
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: widget.darkColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            getResultText(homeA, homeB),
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),

        const SizedBox(height: 16),

        // The same score, but for a different place to travel to
        buildWhiteCard(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "What if my life changes?",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: widget.darkColor,
                ),
              ),
              const SizedBox(height: 12),
              buildCompareRow("Match if I...", homeA.area, homeB.area),
              const Divider(),
              buildCompareRow(
                "study in Lalitpur",
                "${getMatchScoreFor(homeA, "College in Lalitpur")}%",
                "${getMatchScoreFor(homeB, "College in Lalitpur")}%",
              ),
              buildCompareRow(
                "work in Baneshwor",
                "${getMatchScoreFor(homeA, "Job in Baneshwor")}%",
                "${getMatchScoreFor(homeB, "Job in Baneshwor")}%",
              ),
            ],
          ),
        ),
      ],
    );
  }
}
