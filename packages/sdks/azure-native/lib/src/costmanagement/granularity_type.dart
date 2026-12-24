import 'package:pulumi/pulumi.dart' as pulumi;

/// The granularity of rows in the report.
enum GranularityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDaily("Daily"),
  valueHourly("Hourly");

  static GranularityType fromValue(String value) => switch (value) {
    "Daily" => .valueDaily,
    "Hourly" => .valueHourly,
    _ => throw ArgumentError('Unknown GranularityType value: $value'),
  };
}
