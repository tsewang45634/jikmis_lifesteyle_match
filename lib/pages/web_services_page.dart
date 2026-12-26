import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../widgets/web_frame.dart';
import '../widgets/web_title.dart';

class WebServicesPage extends StatelessWidget {
  const WebServicesPage({super.key});

  // One service card
  Widget buildService(String number, String title, String text, IconData icon) {
    return Expanded(
      child: Container(
        height: 290,
        margin: const EdgeInsets.only(right: 18),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: charcoal,
                  child: Icon(icon, size: 20, color: Colors.white),
                ),
                Text(number, style: const TextStyle(fontSize: 12, color: webGrey)),
              ],
            ),
            const SizedBox(height: 26),
            Text(
              title,
              style: const TextStyle(fontFamily: "Marcellus", fontSize: 22, color: charcoal),
            ),
            const SizedBox(height: 10),
            Text(
              text,
              style: const TextStyle(fontSize: 13, height: 1.5, color: webGrey),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WebFrame(
      selected: "Services",
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 14, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WebTitle(
              darkText: "How It",
              brownText: "Works",
              smallText: "Four simple steps from your lifestyle to your home",
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                buildService(
                  "01",
                  "Your Lifestyle",
                  "Tell us your budget, how you travel and if you need a gym.",
                  Icons.person_outline,
                ),
                buildService(
                  "02",
                  "Match Score",
                  "Every home gets a score from 0 to 100 for your life.",
                  Icons.star_border,
                ),
                buildService(
                  "03",
                  "Compare",
                  "See rent, transport cost and travel hours side by side.",
                  Icons.compare_arrows,
                ),
                buildService(
                  "04",
                  "Book",
                  "Choose your move in date and book the home you like.",
                  Icons.event_available,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
