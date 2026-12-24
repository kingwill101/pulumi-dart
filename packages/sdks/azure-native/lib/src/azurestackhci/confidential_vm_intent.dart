import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the customer's intent for updating confidential VM properties
enum ConfidentialVmIntent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enable("Enable"),
  disable("Disable");

  static ConfidentialVmIntent fromValue(String value) => switch (value) {
    "Enable" => .enable,
    "Disable" => .disable,
    _ => throw ArgumentError('Unknown ConfidentialVmIntent value: $value'),
  };
}
