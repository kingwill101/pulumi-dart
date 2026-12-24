import 'package:pulumi/pulumi.dart' as pulumi;

/// Selection of how the threshold should be evaluated.
enum ValidationThresholdType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCountSuccess("CountSuccess"),
  valuePercentSuccess("PercentSuccess");

  static ValidationThresholdType fromValue(String value) => switch (value) {
    "CountSuccess" => .valueCountSuccess,
    "PercentSuccess" => .valuePercentSuccess,
    _ => throw ArgumentError('Unknown ValidationThresholdType value: $value'),
  };
}
