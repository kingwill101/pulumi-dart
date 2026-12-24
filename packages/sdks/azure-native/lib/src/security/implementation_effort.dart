import 'package:pulumi/pulumi.dart' as pulumi;

/// The implementation effort required to remediate this assessment
enum ImplementationEffort(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLow("Low"),
  valueModerate("Moderate"),
  valueHigh("High");

  static ImplementationEffort fromValue(String value) => switch (value) {
    "Low" => .valueLow,
    "Moderate" => .valueModerate,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown ImplementationEffort value: $value'),
  };
}
