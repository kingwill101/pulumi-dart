import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether root access to the volume is granted to clients affected by this rule
enum ElasticRootAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ElasticRootAccess fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ElasticRootAccess value: $value'),
  };
}
