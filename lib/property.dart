// One home (apartment or room) and its details.
class Property {
  final String name;
  final String area;
  final int rent;
  final int transportFare;
  final int commuteMinutes;
  final int transportScore;
  final int gymScore;
  final int shopsScore;
  final String goodPoints;
  final String badPoints;

  Property({
    required this.name,
    required this.area,
    required this.rent,
    required this.transportFare,
    required this.commuteMinutes,
    required this.transportScore,
    required this.gymScore,
    required this.shopsScore,
    required this.goodPoints,
    required this.badPoints,
  });
}
