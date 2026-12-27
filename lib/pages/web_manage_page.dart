import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../widgets/manage_panel.dart';
import '../widgets/web_frame.dart';
import '../widgets/web_title.dart';

// Owner, staff and admin on the PC website
class WebManagePage extends StatelessWidget {
  const WebManagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const WebFrame(
      selected: "Manage",
      child: SingleChildScrollView(
        padding: EdgeInsets.only(top: 14, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WebTitle(
              darkText: "Manage",
              brownText: "Homes",
              smallText: "For owners, staff and admin",
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 620,
              child: ManagePanel(darkColor: charcoal),
            ),
          ],
        ),
      ),
    );
  }
}
