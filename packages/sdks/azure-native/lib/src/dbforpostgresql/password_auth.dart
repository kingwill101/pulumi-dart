import 'package:pulumi/pulumi.dart' as pulumi;

enum PasswordAuth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("enabled"),
  disabled("disabled");

  static PasswordAuth fromValue(String value) => switch (value) {
    "enabled" => .enabled,
    "disabled" => .disabled,
    _ => throw ArgumentError('Unknown PasswordAuth value: $value'),
  };
}
