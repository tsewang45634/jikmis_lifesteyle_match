import 'pages/first_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "LifeMatch",
      theme: ThemeData(
        fontFamily: "Poppins",
        hoverColor: Colors.transparent,
      ),
      home: FirstPage(),
    );
  }
}
