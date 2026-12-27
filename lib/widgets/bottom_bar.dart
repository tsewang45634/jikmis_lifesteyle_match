import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../pages/home_page.dart';
import '../pages/my_bookings_page.dart';
import '../pages/profile_page.dart';
import '../pages/results_page.dart';

// The dark bar at the bottom of the phone pages
class BottomBar extends StatelessWidget {
  final String selected;

  const BottomBar({super.key, required this.selected});

  Widget buildItem(BuildContext context, String name, IconData icon, Widget page) {
    Color iconColor = Colors.white;
    Color lineColor = navy;
    if (name == selected) {
      iconColor = skyBlue;
      lineColor = skyBlue;
    }

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: name,
            icon: Icon(icon, color: iconColor, size: 26),
            onPressed: () {
              // Do nothing if we are already on this page
              if (name == selected) return;

              Navigator.push(
                context,
                MaterialPageRoute(maintainState: false, builder: (context) => page),
              );
            },
          ),
          Container(width: 22, height: 3, color: lineColor),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 76,
          child: Row(
            children: [
              buildItem(context, "Home", Icons.home, HomePage()),
              buildItem(context, "Profile", Icons.person, ProfilePage()),
              buildItem(context, "Matches", Icons.explore, ResultsPage()),
              buildItem(context, "Bookings", Icons.favorite, MyBookingsPage()),
            ],
          ),
        ),
      ),
    );
  }
}
