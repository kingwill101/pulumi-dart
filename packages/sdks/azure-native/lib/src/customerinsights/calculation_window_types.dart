import 'package:pulumi/pulumi.dart' as pulumi;

/// The calculation window.
enum CalculationWindowTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLifetime("Lifetime"),
  valueHour("Hour"),
  valueDay("Day"),
  valueWeek("Week"),
  valueMonth("Month");

  static CalculationWindowTypes fromValue(String value) => switch (value) {
    "Lifetime" => .valueLifetime,
    "Hour" => .valueHour,
    "Day" => .valueDay,
    "Week" => .valueWeek,
    "Month" => .valueMonth,
    _ => throw ArgumentError('Unknown CalculationWindowTypes value: $value'),
  };
}
