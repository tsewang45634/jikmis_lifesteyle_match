import 'property.dart';

// Data that every page can use.
// It is kept only while the app is open.

// The user's lifestyle profile (changed in the profile form)
int budget = 20000;
int maxBudget = 27000;
String stayType = "Monthly rental";
String destination = "College in Lalitpur";
String travelMode = "Bus";
String commuteLimit = "60 min";
String commutePriority = "High";
String budgetPriority = "Medium";
String transportPriority = "Medium";
String shopsPriority = "Low";
String needGym = "Yes";
String needParking = "No";

// Sample homes (sample figures, based on the examples in the proposal)
Property patan = Property(
  name: "Room 2 · Patan",
  area: "Patan",
  photo1: "assets/images/patan_1.jpg",
  photo2: "assets/images/patan_2.jpg",
  photo3: "assets/images/patan_3.jpg",
  rent: 22000,
  nightPrice: 0,
  collegeMinutes: 15,
  collegeFare: 1200,
  jobMinutes: 20,
  jobFare: 1400,
  transportScore: 90,
  gymScore: 95,
  shopsScore: 80,
  gymDistance: "300 m",
  busStopDistance: "200 m",
  isVerified: true,
  parking: "Unknown",
);

Property thamel = Property(
  name: "Room 4 · Thamel",
  area: "Thamel",
  photo1: "assets/images/thamel_1.jpg",
  photo2: "assets/images/thamel_2.jpg",
  photo3: "assets/images/thamel_3.jpg",
  rent: 17000,
  nightPrice: 1200,
  collegeMinutes: 35,
  collegeFare: 2500,
  jobMinutes: 30,
  jobFare: 2200,
  transportScore: 70,
  gymScore: 98,
  shopsScore: 95,
  gymDistance: "150 m",
  busStopDistance: "400 m",
  isVerified: false,
  parking: "No",
);

Property boudha = Property(
  name: "Apartment A · Boudha",
  area: "Boudha",
  photo1: "assets/images/boudha_1.jpg",
  photo2: "assets/images/boudha_2.jpg",
  photo3: "assets/images/boudha_3.jpg",
  rent: 18000,
  nightPrice: 1500,
  collegeMinutes: 55,
  collegeFare: 3500,
  jobMinutes: 65,
  jobFare: 3800,
  transportScore: 75,
  gymScore: 80,
  shopsScore: 90,
  gymDistance: "600 m",
  busStopDistance: "350 m",
  isVerified: true,
  parking: "Yes",
);

// Find a home from its area (used by the compare dropdowns)
Property getHomeByArea(String area) {
  if (area == patan.area) {
    return patan;
  } else if (area == thamel.area) {
    return thamel;
  } else {
    return boudha;
  }
}
