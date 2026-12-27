import 'my_data.dart';
import 'property.dart';

// ---------- Travel ----------

// Minutes for one trip from the home to the place (estimated)
int getMinutes(Property property, String place) {
  int minutes = property.collegeMinutes;
  if (place == "Job in Baneshwor") {
    minutes = property.jobMinutes;
  }

  // The saved minutes are for the bus. A bike is faster, walking is slower.
  if (travelMode == "Bike") {
    minutes = minutes * 2 ~/ 3;
  } else if (travelMode == "Walk") {
    minutes = minutes * 3;
  }
  return minutes;
}

// Travel cost for one month (bike fuel is counted the same as bus fares)
int getFare(Property property, String place) {
  if (travelMode == "Walk") {
    return 0;
  }
  if (place == "Job in Baneshwor") {
    return property.jobFare;
  }
  return property.collegeFare;
}

// Rent and travel together
int getMonthlyTotal(Property property) {
  return property.rent + getFare(property, destination);
}

// Hours = round trip x 22 days, changed from minutes to hours
int getTravelHours(Property property) {
  return getMinutes(property, destination) * 2 * 22 ~/ 60;
}

// "60 min" -> 60
int getLimitMinutes() {
  if (commuteLimit == "30 min") {
    return 30;
  } else if (commuteLimit == "45 min") {
    return 45;
  } else {
    return 60;
  }
}

// ---------- Scores from 0 to 100 ----------

// Change High / Medium / Low into a number
int getWeight(String priority) {
  if (priority == "High") {
    return 3;
  } else if (priority == "Medium") {
    return 2;
  } else {
    return 1;
  }
}

// Full marks up to the target budget, then down to 0 at the maximum
int getBudgetScore(Property property) {
  if (property.rent <= budget) {
    return 100;
  }
  if (property.rent >= maxBudget) {
    return 0;
  }
  return 100 - (property.rent - budget) * 100 ~/ (maxBudget - budget);
}

// Full marks for 15 minutes or less, then down to 0 at the user's limit
int getCommuteScoreFor(Property property, String place) {
  int minutes = getMinutes(property, place);
  int limit = getLimitMinutes();
  if (minutes <= 15) {
    return 100;
  }
  if (minutes >= limit) {
    return 0;
  }
  return 100 - (minutes - 15) * 100 ~/ (limit - 15);
}

int getCommuteScore(Property property) {
  return getCommuteScoreFor(property, destination);
}

// Unknown is never guessed: it gets 50, the middle score
int getParkingScore(Property property) {
  if (property.parking == "Yes") {
    return 100;
  } else if (property.parking == "No") {
    return 0;
  } else {
    return 50;
  }
}

// Checked by the admin = 100, not checked = 50.
// A guest review (1 to 5 stars) counts for half.
int getTrustScore(Property property) {
  int score = 50;
  if (property.isVerified) {
    score = 100;
  }
  if (property.rating > 0) {
    score = (score + property.rating * 20) ~/ 2;
  }
  return score;
}

// Match % = (weight x score) added together, divided by total weights
int getMatchScoreFor(Property property, String place) {
  int budgetWeight = getWeight(budgetPriority);
  int commuteWeight = getWeight(commutePriority);
  int transportWeight = getWeight(transportPriority);
  int shopsWeight = getWeight(shopsPriority);
  int trustWeight = 1;
  int gymWeight = 0;
  if (needGym == "Yes") {
    gymWeight = 2;
  }
  int parkingWeight = 0;
  if (needParking == "Yes") {
    parkingWeight = 2;
  }

  int total = getBudgetScore(property) * budgetWeight +
      getCommuteScoreFor(property, place) * commuteWeight +
      property.transportScore * transportWeight +
      property.shopsScore * shopsWeight +
      getTrustScore(property) * trustWeight +
      property.gymScore * gymWeight +
      getParkingScore(property) * parkingWeight;

  int allWeights = budgetWeight +
      commuteWeight +
      transportWeight +
      shopsWeight +
      trustWeight +
      gymWeight +
      parkingWeight;

  return total ~/ allWeights;
}

// Match % for the place in the user's profile
int getMatchScore(Property property) {
  return getMatchScoreFor(property, destination);
}

// ---------- Best home first ----------

Property getFirstHome() {
  Property best = patan;
  if (getMatchScore(thamel) > getMatchScore(best)) {
    best = thamel;
  }
  if (getMatchScore(boudha) > getMatchScore(best)) {
    best = boudha;
  }
  return best;
}

Property getLastHome() {
  Property lowest = boudha;
  if (getMatchScore(thamel) < getMatchScore(lowest)) {
    lowest = thamel;
  }
  if (getMatchScore(patan) < getMatchScore(lowest)) {
    lowest = patan;
  }
  return lowest;
}

// The home that is not first and not last
Property getMiddleHome() {
  if (patan != getFirstHome() && patan != getLastHome()) {
    return patan;
  } else if (thamel != getFirstHome() && thamel != getLastHome()) {
    return thamel;
  } else {
    return boudha;
  }
}

// ---------- Limits (checked before the score) ----------

// Why this home can't be booked now. Empty text means it can.
String getBookingProblem(Property property) {
  if (property.status == "Booked" || property.status == "Staying") {
    return "Already booked";
  } else if (property.status == "Cleaning") {
    return "Being cleaned";
  } else if (property.status == "Closed") {
    return "Closed by the owner";
  } else if (property.hasProblem) {
    return "Being repaired";
  } else if (stayType == "Short stay" && property.nightPrice == 0) {
    return "Monthly rental only";
  } else {
    return "";
  }
}

// Why this home is not in the matches. Empty text means it is.
String getHiddenReason(Property property) {
  if (property.rent > maxBudget) {
    return "Over your maximum budget";
  }
  return getBookingProblem(property);
}

// ---------- Words for the pages ----------

// Short stays use the night price, monthly rentals use the rent
int getPrice(Property property) {
  if (stayType == "Short stay" && property.nightPrice > 0) {
    return property.nightPrice;
  }
  return property.rent;
}

String getPriceUnit(Property property) {
  if (stayType == "Short stay" && property.nightPrice > 0) {
    return " / night";
  }
  return " / month";
}

String getPriceText(Property property) {
  return "NPR ${getPrice(property)}${getPriceUnit(property)}";
}

String getCommuteText(Property property) {
  String place = "college";
  if (destination == "Job in Baneshwor") {
    place = "work";
  }
  return "About ${getMinutes(property, destination)} min to $place (${travelMode.toLowerCase()})";
}

String getBudgetText(Property property) {
  if (property.rent <= budget) {
    return "Rent is inside your budget";
  }
  return "Rent is NPR ${property.rent - budget} over your target";
}

String getParkingText(Property property) {
  if (property.parking == "Yes") {
    return "Has parking";
  } else if (property.parking == "No") {
    return "No parking";
  } else {
    return "Parking is unknown";
  }
}

// Good, Okay or Check, from a score
String getLabel(int score) {
  if (score >= 80) {
    return "Good";
  } else if (score >= 40) {
    return "Okay";
  } else {
    return "Check";
  }
}

// Unknown parking has no good or bad label
String getParkingLabel(Property property) {
  if (property.parking == "Unknown") {
    return "Unknown";
  }
  return getLabel(getParkingScore(property));
}

// The strongest reason, shown on the cards
String getTopReason(Property property) {
  if (getCommuteScore(property) >= 70) {
    return getCommuteText(property);
  } else if (getBudgetScore(property) >= 70) {
    return getBudgetText(property);
  } else {
    return "Gym ${property.gymDistance} away";
  }
}

// Label for a fact that the admin checks
String getVerifiedText(Property property) {
  if (property.isVerified) {
    return "Verified";
  }
  return "Not checked";
}

String getParkingStatus(Property property) {
  if (property.parking == "Unknown") {
    return "Unknown";
  }
  return "Verified";
}

// Travel time is estimated until a guest answers in a review
String getCommuteStatus(Property property) {
  if (property.travelTimeRight == "Yes") {
    return "Guest confirmed";
  } else if (property.travelTimeRight == "No") {
    return "Guest disagreed";
  }
  return "Estimated";
}
