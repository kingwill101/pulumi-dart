import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity level of the assessment
enum Severity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static Severity fromValue(String value) => switch (value) {
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown Severity value: $value'),
  };
}
