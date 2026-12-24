import 'package:pulumi/pulumi.dart' as pulumi;

/// Interval value in minutes used to create LogAnalytics call rate logs.
enum IntervalInMins(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueThreeMins("ThreeMins"),
  valueFiveMins("FiveMins"),
  valueThirtyMins("ThirtyMins"),
  valueSixtyMins("SixtyMins");

  static IntervalInMins fromValue(String value) => switch (value) {
    "ThreeMins" => .valueThreeMins,
    "FiveMins" => .valueFiveMins,
    "ThirtyMins" => .valueThirtyMins,
    "SixtyMins" => .valueSixtyMins,
    _ => throw ArgumentError('Unknown IntervalInMins value: $value'),
  };
}
