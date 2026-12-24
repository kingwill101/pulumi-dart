import 'package:pulumi/pulumi.dart' as pulumi;

/// lockbox configuration
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled"),
  notConfigured("NotConfigured");

  static State fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    "NotConfigured" => .notConfigured,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
