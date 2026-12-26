import 'package:material_ui/material_ui.dart';
import 'results_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final formKey = GlobalKey<FormState>();

  final budgetController = TextEditingController();

  String stayType = "Monthly rental";
  String commutePriority = "High";
  String budgetPriority = "Medium";
  String needGym = "Yes";

  // Validate budget field
  String? validateBudget(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  @override
  void dispose() {
    budgetController.dispose();
    super.dispose();
  }

  // Go to the results page
  void findMatches() {
    if (!formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsPage(
          budget: int.parse(budgetController.text),
          stayType: stayType,
          commutePriority: commutePriority,
          budgetPriority: budgetPriority,
          needGym: needGym,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Lifestyle Profile"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Icon(
                Icons.home,
                size: 80,
                color: Colors.teal,
              ),

              const Text(
                "Find a home that fits your life",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Budget
              TextFormField(
                controller: budgetController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Monthly Budget (NPR)",
                  border: OutlineInputBorder(),
                ),
                validator: validateBudget,
              ),

              const SizedBox(height: 15),

              // Stay type dropdown
              DropdownButtonFormField<String>(
                value: stayType,
                decoration: const InputDecoration(
                  labelText: "Stay Type",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Short stay",
                    child: Text("Short stay"),
                  ),
                  DropdownMenuItem(
                    value: "Monthly rental",
                    child: Text("Monthly rental"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    stayType = value!;
                  });
                },
              ),

              const SizedBox(height: 15),

              // Commute priority dropdown
              DropdownButtonFormField<String>(
                value: commutePriority,
                decoration: const InputDecoration(
                  labelText: "How important is a short commute?",
                  border: OutlineInputBorder(),
                ),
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

              const SizedBox(height: 15),

              // Budget priority dropdown
              DropdownButtonFormField<String>(
                value: budgetPriority,
                decoration: const InputDecoration(
                  labelText: "How important is low rent?",
                  border: OutlineInputBorder(),
                ),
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

              const SizedBox(height: 15),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Need a gym nearby?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // Yes option
              RadioListTile<String>(
                title: const Text("Yes"),
                value: "Yes",
                groupValue: needGym,
                onChanged: (value) {
                  setState(() {
                    needGym = value!;
                  });
                },
              ),

              // No option
              RadioListTile<String>(
                title: const Text("No"),
                value: "No",
                groupValue: needGym,
                onChanged: (value) {
                  setState(() {
                    needGym = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              // Find matches button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: findMatches,
                  child: const Text("Find My Matches"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
