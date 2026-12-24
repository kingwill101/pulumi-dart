import 'package:pulumi/pulumi.dart' as pulumi;

/// Source of the configuration.
enum ConfigurationSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemDefault("system-default"),
  valueUserOverride("user-override");

  static ConfigurationSource fromValue(String value) => switch (value) {
    "system-default" => .valueSystemDefault,
    "user-override" => .valueUserOverride,
    _ => throw ArgumentError('Unknown ConfigurationSource value: $value'),
  };
}
