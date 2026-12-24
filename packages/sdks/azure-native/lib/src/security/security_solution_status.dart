import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the IoT Security solution.
enum SecuritySolutionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static SecuritySolutionStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown SecuritySolutionStatus value: $value'),
  };
}
