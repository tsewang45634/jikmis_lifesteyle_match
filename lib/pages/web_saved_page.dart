import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../my_data.dart';
import '../property.dart';
import '../widgets/web_frame.dart';
import '../widgets/web_title.dart';
import 'web_detail_page.dart';

class WebSavedPage extends StatefulWidget {
  const WebSavedPage({super.key});

  @override
  State<WebSavedPage> createState() => _WebSavedPageState();
}

class _WebSavedPageState extends State<WebSavedPage> {
  // One home in a wide card
  Widget buildHomeRow(Property property, String text) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => WebDetailPage(property: property)),
        );
      },
      child: Container(
        width: 620,
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(property.photo1, width: 90, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.name,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: charcoal),
                  ),
                  Text(text, style: const TextStyle(fontSize: 13, color: webGrey)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward, size: 18, color: charcoal),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WebFrame(
      selected: "Saved",
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 14, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WebTitle(
              darkText: "Your",
              brownText: "Booking",
              smallText: "The home you booked",
            ),
            const SizedBox(height: 18),

            if (bookedHome == null)
              const Text("No booking yet. Open a home and press Book Now."),
            if (bookedHome != null)
              buildHomeRow(bookedHome!, "Booked: move in $bookedMoveIn, stay $bookedStay"),

            const SizedBox(height: 26),

            const WebTitle(
              darkText: "Saved",
              brownText: "Homes",
              smallText: "Homes you marked with a heart",
            ),
            const SizedBox(height: 18),

            if (patan.saved) buildHomeRow(patan, "NPR ${patan.rent} per month"),
            if (thamel.saved) buildHomeRow(thamel, "NPR ${thamel.rent} per month"),
            if (boudha.saved) buildHomeRow(boudha, "NPR ${boudha.rent} per month"),
            if (!patan.saved && !thamel.saved && !boudha.saved)
              const Text("Press the heart on a home to save it here."),
          ],
        ),
      ),
    );
  }
}
