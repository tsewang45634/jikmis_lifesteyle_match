import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../my_data.dart';
import '../widgets/bottom_bar.dart';
import '../widgets/page_title.dart';
import 'manage_page.dart';
import 'results_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final formKey = GlobalKey<FormState>();

  // Start with the budget that is already saved
  final budgetController = TextEditingController(text: "$budget");
  final maxBudgetController = TextEditingController(text: "$maxBudget");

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

  // The maximum can't be lower than the target
  String? validateMaxBudget(String? value) {
    if (validateBudget(value) != null) {
      return validateBudget(value);
    }
    int? target = int.tryParse(budgetController.text);
    if (target != null && int.parse(value!) < target) {
      return 'Must be the target or more';
    }
    return null;
  }

  @override
  void dispose() {
    budgetController.dispose();
    maxBudgetController.dispose();
    super.dispose();
  }

  // Save the budget and go to the results page
  void findMatches() {
    if (!formKey.currentState!.validate()) return;

    budget = int.parse(budgetController.text);
    maxBudget = int.parse(maxBudgetController.text);

    Navigator.push(
      context,
      MaterialPageRoute(maintainState: false, builder: (context) => ResultsPage()),
    );
  }

  // The rounded look of every input box
  InputDecoration buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: textGrey, fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE3E5EE)),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const BottomBar(selected: "Profile"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PageTitle(title: "My Lifestyle"),

                const SizedBox(height: 18),

                const Text(
                  "Tell us how you live",
                  style: TextStyle(
                    fontFamily: "Syne",
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),
                const Text(
                  "We use this to find homes that fit your life.",
                  style: TextStyle(fontSize: 13, color: textGrey),
                ),

                const SizedBox(height: 24),

                // Budget
                TextFormField(
                  controller: budgetController,
                  keyboardType: TextInputType.number,
                  decoration: buildDecoration("Target Budget (NPR)"),
                  validator: validateBudget,
                ),

                const SizedBox(height: 16),

                // The highest rent the user can pay
                TextFormField(
                  controller: maxBudgetController,
                  keyboardType: TextInputType.number,
                  decoration: buildDecoration("Maximum Budget (NPR)"),
                  validator: validateMaxBudget,
                ),

                const SizedBox(height: 16),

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

                const SizedBox(height: 16),

                // I travel to
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: destination,
                  decoration: buildDecoration("I travel to"),
                  items: const [
                    DropdownMenuItem(value: "College in Lalitpur", child: Text("College in Lalitpur")),
                    DropdownMenuItem(value: "Job in Baneshwor", child: Text("Job in Baneshwor")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      destination = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // I travel by
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: travelMode,
                  decoration: buildDecoration("I travel by"),
                  items: const [
                    DropdownMenuItem(value: "Bus", child: Text("Bus")),
                    DropdownMenuItem(value: "Bike", child: Text("Bike")),
                    DropdownMenuItem(value: "Walk", child: Text("Walk")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      travelMode = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Longest trip I accept
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: commuteLimit,
                  decoration: buildDecoration("Longest trip I accept"),
                  items: const [
                    DropdownMenuItem(value: "30 min", child: Text("30 min")),
                    DropdownMenuItem(value: "45 min", child: Text("45 min")),
                    DropdownMenuItem(value: "60 min", child: Text("60 min")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      commuteLimit = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Commute priority dropdown
                DropdownButtonFormField<String>(
                  value: commutePriority,
                  decoration: buildDecoration("How important is a short commute?"),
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

                const SizedBox(height: 16),

                // Budget priority dropdown
                DropdownButtonFormField<String>(
                  value: budgetPriority,
                  decoration: buildDecoration("How important is low rent?"),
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

                const SizedBox(height: 16),

                // How important is a bus stop nearby?
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: transportPriority,
                  decoration: buildDecoration("How important is a bus stop nearby?"),
                  items: const [
                    DropdownMenuItem(value: "High", child: Text("High")),
                    DropdownMenuItem(value: "Medium", child: Text("Medium")),
                    DropdownMenuItem(value: "Low", child: Text("Low")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      transportPriority = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // How important are shops nearby?
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: shopsPriority,
                  decoration: buildDecoration("How important are shops nearby?"),
                  items: const [
                    DropdownMenuItem(value: "High", child: Text("High")),
                    DropdownMenuItem(value: "Medium", child: Text("Medium")),
                    DropdownMenuItem(value: "Low", child: Text("Low")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      shopsPriority = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Do you need parking?
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: needParking,
                  decoration: buildDecoration("Do you need parking?"),
                  items: const [
                    DropdownMenuItem(value: "Yes", child: Text("Yes")),
                    DropdownMenuItem(value: "No", child: Text("No")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      needParking = value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  "Need a gym nearby?",
                  style: TextStyle(
                    fontFamily: "Syne",
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),

                // Yes option
                RadioListTile<String>(
                  title: const Text("Yes"),
                  activeColor: navy,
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
                  activeColor: navy,
                  value: "No",
                  groupValue: needGym,
                  onChanged: (value) {
                    setState(() {
                      needGym = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Find matches button
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: findMatches,
                    child: const Text(
                      "Find My Matches",
                      style: TextStyle(fontFamily: "Syne", fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Opens the owner, staff and admin page
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(maintainState: false, builder: (context) => ManagePage()),
                      );
                    },
                    icon: const Icon(Icons.admin_panel_settings_outlined, color: navy),
                    label: const Text(
                      "Owner, staff and admin",
                      style: TextStyle(color: navy),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
