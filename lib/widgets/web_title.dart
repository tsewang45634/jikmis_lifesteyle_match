import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';

// Big two-colour heading with a small line under it (PC pages)
class WebTitle extends StatelessWidget {
  final String darkText;
  final String brownText;
  final String smallText;

  const WebTitle({
    super.key,
    required this.darkText,
    required this.brownText,
    required this.smallText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "$darkText ",
              style: const TextStyle(fontFamily: "Marcellus", fontSize: 42, color: charcoal),
            ),
            Text(
              brownText,
              style: const TextStyle(fontFamily: "Marcellus", fontSize: 42, color: brown),
            ),
          ],
        ),
        Text(smallText, style: const TextStyle(fontSize: 14, color: webGrey)),
      ],
    );
  }
}
