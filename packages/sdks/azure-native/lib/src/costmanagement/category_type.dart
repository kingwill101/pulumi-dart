import 'package:pulumi/pulumi.dart' as pulumi;

/// The category of the budget.
/// - 'Cost' defines a Budget.
/// - 'ReservationUtilization' defines a Reservation Utilization Alert Rule.
enum CategoryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cost("Cost"),
  valueReservationUtilization("ReservationUtilization");

  static CategoryType fromValue(String value) => switch (value) {
    "Cost" => .cost,
    "ReservationUtilization" => .valueReservationUtilization,
    _ => throw ArgumentError('Unknown CategoryType value: $value'),
  };
}
