import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of generation to be used for generating Manifest.
enum ManifestGenerationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static ManifestGenerationMode fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ManifestGenerationMode value: $value'),
  };
}
