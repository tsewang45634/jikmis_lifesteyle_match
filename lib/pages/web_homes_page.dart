import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../match_score.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/compare_table.dart';
import '../widgets/web_frame.dart';
import '../widgets/web_title.dart';
import 'web_detail_page.dart';

class WebHomesPage extends StatefulWidget {
  const WebHomesPage({super.key});

  @override
  State<WebHomesPage> createState() => _WebHomesPageState();
}

class _WebHomesPageState extends State<WebHomesPage> {
  final formKey = GlobalKey<FormState>();
  final budgetController = TextEditingController(text: "$budget");

  // Validate budget field
  String? validateBudget(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (int.tryParse(value) == null) {
      return 'Please type numbers only';
    }
    return null;
  }

  @override
  void dispose() {
    budgetController.dispose();
    super.dispose();
  }

  // Save the budget and show the new match scores
  void updateMatches() {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      budget = int.parse(budgetController.text);
    });
  }

  InputDecoration buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 13, color: webGrey),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  // One home: photo, match %, name and rent
  Widget buildHomeCard(Property property) {
    IconData heartIcon = Icons.favorite_border;
    if (property.saved) {
      heartIcon = Icons.favorite;
    }

    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => WebDetailPage(property: property)),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(left: 18),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white70,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      property.photo1,
                      width: double.infinity,
                      height: 230,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    left: 10,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: charcoal,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        "${getMatchScore(property)}% match",
                        style: const TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 6,
                    top: 6,
                    child: IconButton(
                      tooltip: "Save",
                      style: IconButton.styleFrom(backgroundColor: cream),
                      icon: Icon(heartIcon, size: 18, color: brown),
                      onPressed: () {
                        setState(() {
                          property.saved = !property.saved;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                property.name,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: charcoal),
              ),
              Text(
                property.goodPoint1,
                style: const TextStyle(fontSize: 12, color: webGrey),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "NPR ${property.rent}",
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: brown),
                    ),
                  ),
                  const Icon(Icons.arrow_forward, size: 18, color: charcoal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Form on the left side
  Widget buildProfileForm() {
    return Container(
      width: 270,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "My Lifestyle",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: charcoal),
            ),

            const SizedBox(height: 16),

            // Budget
            TextFormField(
              controller: budgetController,
              keyboardType: TextInputType.number,
              decoration: buildDecoration("Monthly Budget (NPR)"),
              validator: validateBudget,
            ),

            const SizedBox(height: 14),

            // Stay type dropdown
            DropdownButtonFormField<String>(
              value: stayType,
              decoration: buildDecoration("Stay Type"),
              items: const [
                DropdownMenuItem(value: "Short stay", child: Text("Short stay")),
                DropdownMenuItem(value: "Monthly rental", child: Text("Monthly rental")),
              ],
              onChanged: (value) {
                setState(() {
                  stayType = value!;
                });
              },
            ),

            const SizedBox(height: 14),

            // Commute priority dropdown
            DropdownButtonFormField<String>(
              value: commutePriority,
              decoration: buildDecoration("Short commute"),
              items: const [
                DropdownMenuItem(value: "High", child: Text("High")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "Low", child: Text("Low")),
              ],
              onChanged: (value) {
                setState(() {
                  commutePriority = value!;
                });
              },
            ),

            const SizedBox(height: 14),

            // Budget priority dropdown
            DropdownButtonFormField<String>(
              value: budgetPriority,
              decoration: buildDecoration("Low rent"),
              items: const [
                DropdownMenuItem(value: "High", child: Text("High")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "Low", child: Text("Low")),
              ],
              onChanged: (value) {
                setState(() {
                  budgetPriority = value!;
                });
              },
            ),

            const SizedBox(height: 14),

            // Gym dropdown
            DropdownButtonFormField<String>(
              value: needGym,
              decoration: buildDecoration("Need a gym nearby?"),
              items: const [
                DropdownMenuItem(value: "Yes", child: Text("Yes")),
                DropdownMenuItem(value: "No", child: Text("No")),
              ],
              onChanged: (value) {
                setState(() {
                  needGym = value!;
                });
              },
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: charcoal,
                  foregroundColor: Colors.white,
                ),
                onPressed: updateMatches,
                child: const Text("Find My Matches"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WebFrame(
      selected: "Homes",
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 14, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WebTitle(
              darkText: "Your",
              brownText: "Matches",
              smallText: "$stayType, budget NPR $budget per month",
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildProfileForm(),
                buildHomeCard(patan),
                buildHomeCard(thamel),
                buildHomeCard(boudha),
              ],
            ),

            const SizedBox(height: 34),

            const WebTitle(
              darkText: "Compare",
              brownText: "Homes",
              smallText: "Boudha and Patan side by side. Cheaper isn't always better value.",
            ),

            const SizedBox(height: 20),

            const SizedBox(
              width: 620,
              child: CompareTable(darkColor: charcoal),
            ),
          ],
        ),
      ),
    );
  }
}
