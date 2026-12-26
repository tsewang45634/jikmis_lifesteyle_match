import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../property.dart';

// Full screen photo with small photos at the bottom (design image 2)
class RoomPhotoPage extends StatefulWidget {
  final Property property;

  const RoomPhotoPage({super.key, required this.property});

  @override
  State<RoomPhotoPage> createState() => _RoomPhotoPageState();
}

class _RoomPhotoPageState extends State<RoomPhotoPage> {
  int photoNumber = 1;

  // Path of the photo with this number
  String getPhoto(int number) {
    if (number == 1) {
      return widget.property.photo1;
    } else if (number == 2) {
      return widget.property.photo2;
    } else {
      return widget.property.photo3;
    }
  }

  // One small photo. Tapping it makes it the big photo.
  Widget buildSmallPhoto(int number) {
    Color borderColor = Colors.white54;
    if (photoNumber == number) {
      borderColor = skyBlue;
    }

    return InkWell(
      onTap: () {
        setState(() {
          photoNumber = number;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(getPhoto(number), width: 78, height: 78, fit: BoxFit.cover),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(getPhoto(photoNumber), fit: BoxFit.cover),
          ),

          Positioned(
            left: 20,
            top: 50,
            child: IconButton(
              tooltip: "Back",
              style: IconButton.styleFrom(
                backgroundColor: navy,
                fixedSize: const Size(46, 46),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          Positioned(
            left: 20,
            right: 20,
            bottom: 40,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${widget.property.name}   $photoNumber / 3",
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      buildSmallPhoto(1),
                      buildSmallPhoto(2),
                      buildSmallPhoto(3),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
