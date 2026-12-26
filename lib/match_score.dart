import 'my_data.dart';
import 'property.dart';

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

// Full marks if rent is inside budget, then lower as rent goes over
int getBudgetScore(Property property) {
  if (property.rent <= budget) {
    return 100;
  }
  int score = 100 - (property.rent - budget) ~/ 50;
  if (score < 0) {
    score = 0;
  }
  return score;
}

// Full marks for 15 minutes or less, then lower for longer trips
int getCommuteScore(Property property) {
  if (property.commuteMinutes <= 15) {
    return 100;
  }
  int score = 100 - (property.commuteMinutes - 15) * 2;
  if (score < 0) {
    score = 0;
  }
  return score;
}

// Match % = (weight x score) added together, divided by total weights
int getMatchScore(Property property) {
  int budgetWeight = getWeight(budgetPriority);
  int commuteWeight = getWeight(commutePriority);
  int transportWeight = 1;
  int shopsWeight = 1;
  int gymWeight = 0;
  if (needGym == "Yes") {
    gymWeight = 2;
  }

  int total = getBudgetScore(property) * budgetWeight +
      getCommuteScore(property) * commuteWeight +
      property.transportScore * transportWeight +
      property.gymScore * gymWeight +
      property.shopsScore * shopsWeight;

  int allWeights =
      budgetWeight + commuteWeight + transportWeight + gymWeight + shopsWeight;

  return total ~/ allWeights;
}

// "3 months" -> 3
int getMonths(String stay) {
  if (stay == "3 months") {
    return 3;
  } else if (stay == "6 months") {
    return 6;
  } else {
    return 1;
  }
}
