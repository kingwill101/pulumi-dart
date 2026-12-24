import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes if policy managed rules will inspect the request body content.
enum PolicyRequestBodyCheck(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static PolicyRequestBodyCheck fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown PolicyRequestBodyCheck value: $value'),
  };
}
