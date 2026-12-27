import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../widgets/manage_panel.dart';
import '../widgets/page_title.dart';

// Owner, staff and admin on the phone
class ManagePage extends StatelessWidget {
  const ManagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              PageTitle(title: "Manage Homes"),
              SizedBox(height: 16),
              ManagePanel(darkColor: navy),
            ],
          ),
        ),
      ),
    );
  }
}
