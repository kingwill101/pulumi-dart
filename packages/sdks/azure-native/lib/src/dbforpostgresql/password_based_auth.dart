import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the server supports password based authentication.
enum PasswordBasedAuth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static PasswordBasedAuth fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown PasswordBasedAuth value: $value'),
  };
}
