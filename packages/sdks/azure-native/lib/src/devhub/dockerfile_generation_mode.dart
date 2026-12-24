import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of generation to be used for generating Dockerfiles.
enum DockerfileGenerationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static DockerfileGenerationMode fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DockerfileGenerationMode value: $value'),
  };
}
