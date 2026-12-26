import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';

// Back arrow with a centred title (design image 2)
class PageTitle extends StatelessWidget {
  final String title;

  const PageTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          tooltip: "Back",
          icon: const Icon(Icons.arrow_back, color: navy),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: "Syne",
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: navy,
            ),
          ),
        ),
        const SizedBox(width: 48),
      ],
    );
  }
}
