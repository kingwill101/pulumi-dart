import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the spark config.
enum ConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  customized("Customized"),
  artifact("Artifact");

  static ConfigurationType fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Customized" => .customized,
    "Artifact" => .artifact,
    _ => throw ArgumentError('Unknown ConfigurationType value: $value'),
  };
}
