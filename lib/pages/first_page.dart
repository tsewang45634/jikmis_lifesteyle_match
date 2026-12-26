import 'package:material_ui/material_ui.dart';
import 'start_page.dart';
import 'web_home_page.dart';

// Chooses the design: PC website on a wide screen, phone app on a small one
class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery tells us the size of the screen
    double screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 1100) {
      return const WebHomePage();
    } else {
      return const StartPage();
    }
  }
}
