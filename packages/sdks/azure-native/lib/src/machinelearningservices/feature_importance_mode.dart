import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of operation for computing feature importance.
enum FeatureImportanceMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static FeatureImportanceMode fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown FeatureImportanceMode value: $value'),
  };
}
