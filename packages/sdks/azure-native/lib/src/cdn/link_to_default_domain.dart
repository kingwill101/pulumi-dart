import 'package:pulumi/pulumi.dart' as pulumi;

/// whether this route will be linked to the default endpoint domain.
enum LinkToDefaultDomain(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static LinkToDefaultDomain fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown LinkToDefaultDomain value: $value'),
  };
}
