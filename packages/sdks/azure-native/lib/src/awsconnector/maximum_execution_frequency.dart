import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum MaximumExecutionFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oneHour("One_Hour"),
  sixHours("Six_Hours"),
  threeHours("Three_Hours"),
  twelveHours("Twelve_Hours"),
  twentyFourHours("TwentyFour_Hours");

  static MaximumExecutionFrequency fromValue(String value) => switch (value) {
    "One_Hour" => .oneHour,
    "Six_Hours" => .sixHours,
    "Three_Hours" => .threeHours,
    "Twelve_Hours" => .twelveHours,
    "TwentyFour_Hours" => .twentyFourHours,
    _ => throw ArgumentError('Unknown MaximumExecutionFrequency value: $value'),
  };
}
