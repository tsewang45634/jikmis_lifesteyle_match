// One home (apartment or room) and its details.
class Property {
  final String name;
  final String area;
  final String photo1;
  final String photo2;
  final String photo3;
  final int rent;
  final int transportFare;
  final int commuteMinutes;
  final int transportScore;
  final int gymScore;
  final int shopsScore;
  final String gymDistance;
  final String goodPoint1;
  final String goodPoint2;
  final String badPoint;

  // Not final, because the heart button changes it
  bool saved = false;

  Property({
    required this.name,
    required this.area,
    required this.photo1,
    required this.photo2,
    required this.photo3,
    required this.rent,
    required this.transportFare,
    required this.commuteMinutes,
    required this.transportScore,
    required this.gymScore,
    required this.shopsScore,
    required this.gymDistance,
    required this.goodPoint1,
    required this.goodPoint2,
    required this.badPoint,
  });
}
