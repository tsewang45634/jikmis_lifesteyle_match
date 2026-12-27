import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../booking_actions.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';

// The other side of the app: owner, staff and admin.
// Used on the phone and on the PC website.
class ManagePanel extends StatefulWidget {
  final Color darkColor;

  const ManagePanel({super.key, required this.darkColor});

  @override
  State<ManagePanel> createState() => _ManagePanelState();
}

class _ManagePanelState extends State<ManagePanel> {
  String role = "Owner";

  // ---------- Small parts ----------

  Widget buildRole(String name, IconData icon) {
    Color boxColor = Colors.white;
    Color textColor = widget.darkColor;
    if (role == name) {
      boxColor = widget.darkColor;
      textColor = Colors.white;
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: InkWell(
          onTap: () {
            setState(() {
              role = name;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.black12),
            ),
            child: Column(
              children: [
                Icon(icon, color: textColor, size: 22),
                const SizedBox(height: 4),
                Text(name, style: TextStyle(fontSize: 12, color: textColor)),
              ],
            ),
          ),
        ),
      ),
    );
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

  // Name of the home with its status on the right
  Widget buildTopRow(Property property) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              property.name,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: widget.darkColor,
              ),
            ),
          ),
          Text(property.status, style: const TextStyle(fontSize: 12, color: textGrey)),
        ],
      ),
    );
  }

  Widget buildLine(String label, String value) {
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

  ButtonStyle buildButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: widget.darkColor,
      foregroundColor: Colors.white,
    );
  }

  // ---------- Owner ----------

  // A new rent must be checked by the admin again
  void changeRent(Property property, int amount) {
    if (property.rent + amount < 1000) return;

    setState(() {
      property.rent = property.rent + amount;
      property.isVerified = false;
    });
  }

  Widget buildOwnerCard(Property property) {
    return buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTopRow(property),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Rent NPR ${property.rent}",
                  style: const TextStyle(fontSize: 13, color: textGrey),
                ),
              ),
              IconButton(
                tooltip: "Lower rent",
                icon: Icon(Icons.remove_circle_outline, color: widget.darkColor),
                onPressed: () {
                  changeRent(property, -500);
                },
              ),
              IconButton(
                tooltip: "Raise rent",
                icon: Icon(Icons.add_circle_outline, color: widget.darkColor),
                onPressed: () {
                  changeRent(property, 500);
                },
              ),
            ],
          ),
          buildLine("Income", "NPR ${property.income}"),

          if (property.status == "Available")
            TextButton(
              onPressed: () {
                setState(() {
                  property.status = "Closed";
                });
              },
              child: Text("Close for booking", style: TextStyle(color: widget.darkColor)),
            ),
          if (property.status == "Closed")
            TextButton(
              onPressed: () {
                setState(() {
                  property.status = "Available";
                });
              },
              child: Text("Open for booking", style: TextStyle(color: widget.darkColor)),
            ),

          if (property.visitStatus == "Requested") buildVisitRequest(property),
        ],
      ),
    );
  }

  // The owner sees the match score and the reasons before answering
  Widget buildVisitRequest(Property property) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: softGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Visit request: ${property.visitDay} January",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: widget.darkColor,
            ),
          ),
          Text(
            "${getMatchScore(property)}% match, $stayType",
            style: const TextStyle(fontSize: 13, color: textGrey),
          ),
          Text(
            getBudgetText(property),
            style: const TextStyle(fontSize: 13, color: textGrey),
          ),
          Text(
            getCommuteText(property),
            style: const TextStyle(fontSize: 13, color: textGrey),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ElevatedButton(
                style: buildButtonStyle(),
                onPressed: () {
                  setState(() {
                    property.visitStatus = "Accepted";
                  });
                },
                child: const Text("Accept"),
              ),
              const SizedBox(width: 10),
              TextButton(
                onPressed: () {
                  setState(() {
                    property.visitStatus = "Declined";
                  });
                },
                child: const Text("Decline", style: TextStyle(color: totalPink)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------- Staff ----------

  String getTaskText(Property property) {
    if (property.status == "Booked") {
      return "Check in ${property.people} on ${property.moveIn}";
    } else if (property.status == "Staying") {
      return "Guest is staying for ${property.stay}";
    } else if (property.status == "Cleaning") {
      return "Clean the room after check-out";
    } else {
      return "No task";
    }
  }

  Widget buildStaffCard(Property property) {
    return buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTopRow(property),
          Text(getTaskText(property), style: const TextStyle(fontSize: 13, color: textGrey)),
          if (property.status == "Booked" && !property.isPaid)
            Text(
              "Collect NPR ${property.stayPrice + property.deposit} in cash",
              style: const TextStyle(fontSize: 13, color: totalPink),
            ),
          const SizedBox(height: 10),

          if (property.status == "Booked")
            ElevatedButton(
              style: buildButtonStyle(),
              onPressed: () {
                setState(() {
                  checkIn(property);
                });
              },
              child: const Text("Check In"),
            ),
          if (property.status == "Staying")
            ElevatedButton(
              style: buildButtonStyle(),
              onPressed: () {
                setState(() {
                  checkOut(property);
                });
              },
              child: const Text("Check Out"),
            ),
          if (property.status == "Cleaning")
            ElevatedButton(
              style: buildButtonStyle(),
              onPressed: () {
                setState(() {
                  property.status = "Available";
                });
              },
              child: const Text("Cleaning Done"),
            ),

          // A home with a problem can't be booked until it is repaired
          if (!property.hasProblem)
            TextButton(
              onPressed: () {
                setState(() {
                  property.hasProblem = true;
                });
              },
              child: Text("Report a problem", style: TextStyle(color: widget.darkColor)),
            ),
          if (property.hasProblem)
            TextButton(
              onPressed: () {
                setState(() {
                  property.hasProblem = false;
                });
              },
              child: const Text("Needs repair. Mark as fixed", style: TextStyle(color: totalPink)),
            ),
        ],
      ),
    );
  }

  // ---------- Admin ----------

  // 1 if the home has a guest or a booking, 0 if not
  int countBooked(Property property) {
    if (property.status == "Booked" || property.status == "Staying") {
      return 1;
    }
    return 0;
  }

  // Work that is waiting for the staff
  int countTasks(Property property) {
    int tasks = 0;
    if (property.status == "Booked" || property.status == "Cleaning") {
      tasks = tasks + 1;
    }
    if (property.hasProblem) {
      tasks = tasks + 1;
    }
    return tasks;
  }

  Widget buildReport() {
    int booked = countBooked(patan) + countBooked(thamel) + countBooked(boudha);
    int tasks = countTasks(patan) + countTasks(thamel) + countTasks(boudha);
    int income = patan.income + thamel.income + boudha.income;
    int average = (getMatchScore(patan) + getMatchScore(thamel) + getMatchScore(boudha)) ~/ 3;

    return buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Report",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: widget.darkColor),
          ),
          const SizedBox(height: 10),
          buildLine("Homes booked", "$booked of 3 (${booked * 100 ~/ 3}%)"),
          buildLine("Income", "NPR $income"),
          buildLine("Open staff tasks", "$tasks"),
          buildLine("Average match", "$average%"),
        ],
      ),
    );
  }

  Widget buildAdminCard(Property property) {
    return buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTopRow(property),
          buildLine("Rent and photos", getVerifiedText(property)),
          buildLine("Parking", property.parking),
          if (property.rating > 0) buildLine("Guest review", "${property.rating} of 5 stars"),

          if (!property.isVerified)
            ElevatedButton(
              style: buildButtonStyle(),
              onPressed: () {
                setState(() {
                  property.isVerified = true;
                });
              },
              child: const Text("Mark as Verified"),
            ),

          if (property.parking == "Unknown")
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      property.parking = "Yes";
                    });
                  },
                  child: Text("Has parking", style: TextStyle(color: widget.darkColor)),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      property.parking = "No";
                    });
                  },
                  child: Text("No parking", style: TextStyle(color: widget.darkColor)),
                ),
              ],
            ),

          if (property.rating > 0 && !property.canReview)
            TextButton(
              onPressed: () {
                setState(() {
                  property.rating = 0;
                });
              },
              child: const Text("Remove review", style: TextStyle(color: totalPink)),
            ),
        ],
      ),
    );
  }

  // The card for the chosen role
  Widget buildHomeCard(Property property) {
    if (role == "Owner") {
      return buildOwnerCard(property);
    } else if (role == "Staff") {
      return buildStaffCard(property);
    } else {
      return buildAdminCard(property);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            buildRole("Owner", Icons.home_work),
            buildRole("Staff", Icons.cleaning_services),
            buildRole("Admin", Icons.verified_user),
          ],
        ),
        const SizedBox(height: 20),
        if (role == "Admin") buildReport(),
        buildHomeCard(patan),
        buildHomeCard(thamel),
        buildHomeCard(boudha),
      ],
    );
  }
}
