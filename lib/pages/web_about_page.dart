import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../widgets/web_frame.dart';
import '../widgets/web_title.dart';

class WebAboutPage extends StatelessWidget {
  const WebAboutPage({super.key});

  Widget buildPhoto(String path, double height) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 18),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Image.asset(path, height: height, fit: BoxFit.cover),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WebFrame(
      selected: "About",
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 14, bottom: 30),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WebTitle(
                    darkText: "About",
                    brownText: "LifeMatch",
                    smallText: "Find a home that fits your life",
                  ),
                  SizedBox(height: 26),
                  Text(
                    "Most websites only show the rent. But a cheap room far from "
                    "college can cost you hours of travel every month.",
                    style: TextStyle(fontSize: 15, height: 1.6, color: charcoal),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "LifeMatch looks at your budget, your commute, public transport, "
                    "gyms and shops. Then it gives every home one simple match score, "
                    "and shows you the reasons.",
                    style: TextStyle(fontSize: 15, height: 1.6, color: charcoal),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "The homes in this version are samples from Kathmandu Valley.",
                    style: TextStyle(fontSize: 13, color: webGrey),
                  ),
                ],
              ),
            ),
            buildPhoto("assets/images/terrace.jpg", 440),
            buildPhoto("assets/images/patan_2.jpg", 360),
          ],
        ),
      ),
    );
  }
}
