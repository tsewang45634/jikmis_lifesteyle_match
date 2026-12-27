// One home (apartment or room) and its details.
class Property {
  final String name;
  final String area;
  final String photo1;
  final String photo2;
  final String photo3;

  // Price for one night. 0 means the home has no short stays.
  final int nightPrice;

  // Travel by bus to the two places the user can choose
  final int collegeMinutes;
  final int collegeFare;
  final int jobMinutes;
  final int jobFare;

  final int transportScore;
  final int gymScore;
  final int shopsScore;
  final String gymDistance;
  final String busStopDistance;

  // The values below are not final, because the app changes them

  // Changed by the owner
  int rent;
  String visitStatus = ""; // "", Requested, Accepted or Declined
  String visitDay = "";

  // Changed by the admin. Parking is Yes, No or Unknown.
  bool isVerified;
  String parking;

  // Available, Booked, Staying, Cleaning or Closed
  String status = "Available";
  bool hasProblem = false;

  // The booking of this home
  String moveIn = "";
  String stay = "";
  String people = "";
  String payment = "";
  int stayPrice = 0;
  int deposit = 0;
  bool isPaid = false;

  // Money this home has earned
  int income = 0;

  // Changed by the user
  bool saved = false;
  bool canReview = false;
  int rating = 0; // 0 means no review yet
  String travelTimeRight = "Not sure"; // Yes, No or Not sure

  Property({
    required this.name,
    required this.area,
    required this.photo1,
    required this.photo2,
    required this.photo3,
    required this.rent,
    required this.nightPrice,
    required this.collegeMinutes,
    required this.collegeFare,
    required this.jobMinutes,
    required this.jobFare,
    required this.transportScore,
    required this.gymScore,
    required this.shopsScore,
    required this.gymDistance,
    required this.busStopDistance,
    required this.isVerified,
    required this.parking,
  });
}
