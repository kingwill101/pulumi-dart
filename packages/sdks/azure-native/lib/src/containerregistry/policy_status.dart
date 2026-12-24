import 'package:pulumi/pulumi.dart' as pulumi;

/// The value that indicates whether the policy is enabled or not.
enum PolicyStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static PolicyStatus fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PolicyStatus value: $value'),
  };
}
