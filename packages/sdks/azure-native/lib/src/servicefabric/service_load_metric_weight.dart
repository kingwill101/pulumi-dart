import 'package:pulumi/pulumi.dart' as pulumi;

/// The service load metric relative weight, compared to other metrics configured for this service, as a number.
enum ServiceLoadMetricWeight(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueZero("Zero"),
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static ServiceLoadMetricWeight fromValue(String value) => switch (value) {
    "Zero" => .valueZero,
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown ServiceLoadMetricWeight value: $value'),
  };
}
