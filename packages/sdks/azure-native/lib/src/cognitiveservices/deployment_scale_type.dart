import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment scale type.
enum DeploymentScaleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueManual("Manual");

  static DeploymentScaleType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown DeploymentScaleType value: $value'),
  };
}
