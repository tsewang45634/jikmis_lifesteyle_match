import 'property.dart';

// Data that every page can use.
// It is kept only while the app is open.

// The user's lifestyle profile (changed in the profile form)
int budget = 20000;
String stayType = "Monthly rental";
String commutePriority = "High";
String budgetPriority = "Medium";
String needGym = "Yes";

// The home the user booked (null means no booking yet)
Property? bookedHome;
String bookedMoveIn = "";
String bookedStay = "";

// Sample homes (illustrative figures from the proposal)
Property patan = Property(
  name: "Room 2 · Patan",
  area: "Patan",
  photo1: "assets/images/patan_1.jpg",
  photo2: "assets/images/patan_2.jpg",
  photo3: "assets/images/patan_3.jpg",
  rent: 22000,
  transportFare: 1200,
  commuteMinutes: 15,
  transportScore: 90,
  gymScore: 95,
  shopsScore: 80,
  gymDistance: "300 m",
  goodPoint1: "About 15 min to college",
  goodPoint2: "Bus stop 200 m away",
  badPoint: "Higher rent",
);

Property thamel = Property(
  name: "Room 4 · Thamel",
  area: "Thamel",
  photo1: "assets/images/thamel_1.jpg",
  photo2: "assets/images/thamel_2.jpg",
  photo3: "assets/images/thamel_3.jpg",
  rent: 17000,
  transportFare: 2500,
  commuteMinutes: 35,
  transportScore: 70,
  gymScore: 98,
  shopsScore: 95,
  gymDistance: "150 m",
  goodPoint1: "Low rent",
  goodPoint2: "Many shops nearby",
  badPoint: "About 35 min to college",
);

Property boudha = Property(
  name: "Apartment A · Boudha",
  area: "Boudha",
  photo1: "assets/images/boudha_1.jpg",
  photo2: "assets/images/boudha_2.jpg",
  photo3: "assets/images/boudha_3.jpg",
  rent: 18000,
  transportFare: 3500,
  commuteMinutes: 55,
  transportScore: 75,
  gymScore: 80,
  shopsScore: 90,
  gymDistance: "Nearby",
  goodPoint1: "Low rent",
  goodPoint2: "Market nearby",
  badPoint: "About 55 min to college",
);
