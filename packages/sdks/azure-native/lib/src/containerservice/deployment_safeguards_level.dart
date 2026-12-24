import 'package:pulumi/pulumi.dart' as pulumi;

/// The deployment safeguards level. Possible values are Warn and Enforce
enum DeploymentSafeguardsLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  warn("Warn"),
  enforce("Enforce");

  static DeploymentSafeguardsLevel fromValue(String value) => switch (value) {
    "Warn" => .warn,
    "Enforce" => .enforce,
    _ => throw ArgumentError('Unknown DeploymentSafeguardsLevel value: $value'),
  };
}
