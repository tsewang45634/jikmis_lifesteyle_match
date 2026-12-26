import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../widgets/compare_table.dart';
import '../widgets/page_title.dart';

class ComparePage extends StatelessWidget {
  const ComparePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              PageTitle(title: "Compare Homes"),

              SizedBox(height: 20),

              Text(
                "Cheaper isn't always better value",
                style: TextStyle(
                  fontFamily: "Syne",
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: navy,
                ),
              ),

              SizedBox(height: 20),

              CompareTable(darkColor: navy),
            ],
          ),
        ),
      ),
    );
  }
}
