import 'match_score.dart';
import 'my_data.dart';
import 'property.dart';

// Everything that changes a booking.
// Available -> Booked -> Staying -> Cleaning -> Available

// The first choice in the "Stay" dropdown
String getFirstStay() {
  if (stayType == "Short stay") {
    return "3 nights";
  }
  return "1 month";
}

// Price of the whole stay
int getStayPrice(Property property, String stay) {
  if (stay == "3 nights") {
    return property.nightPrice * 3;
  } else if (stay == "7 nights") {
    return property.nightPrice * 7;
  } else if (stay == "3 months") {
    return property.rent * 3;
  } else if (stay == "6 months") {
    return property.rent * 6;
  } else {
    return property.rent;
  }
}

// Monthly rentals pay a deposit. The guest gets it back at check-out.
int getDeposit(String stay) {
  if (stay == "3 nights" || stay == "7 nights") {
    return 0;
  }
  return 5000;
}

void bookHome(Property property, String moveIn, String stay, String people, String payment) {
  // Stops two bookings for the same home
  if (getBookingProblem(property) != "") return;

  property.status = "Booked";
  property.moveIn = moveIn;
  property.stay = stay;
  property.people = people;
  property.payment = payment;
  property.stayPrice = getStayPrice(property, stay);
  property.deposit = getDeposit(stay);

  // Cash is paid later, at check-in
  property.isPaid = false;
  if (payment != "Cash") {
    payBooking(property);
  }
}

void payBooking(Property property) {
  property.isPaid = true;
  property.income = property.income + property.stayPrice;
}

void cancelBooking(Property property) {
  // Give the money back
  if (property.isPaid) {
    property.income = property.income - property.stayPrice;
    property.isPaid = false;
  }
  property.status = "Available";
}

void checkIn(Property property) {
  property.status = "Staying";
  if (!property.isPaid) {
    payBooking(property);
  }
}

// After check-out the room needs cleaning and the guest can write a review
void checkOut(Property property) {
  property.status = "Cleaning";
  property.canReview = true;
}
