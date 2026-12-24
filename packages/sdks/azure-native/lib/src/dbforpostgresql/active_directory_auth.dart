import 'package:pulumi/pulumi.dart' as pulumi;

enum ActiveDirectoryAuth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("enabled"),
  disabled("disabled");

  static ActiveDirectoryAuth fromValue(String value) => switch (value) {
    "enabled" => .enabled,
    "disabled" => .disabled,
    _ => throw ArgumentError('Unknown ActiveDirectoryAuth value: $value'),
  };
}
