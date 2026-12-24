import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the spark config properties file.
enum ConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFile("File"),
  valueArtifact("Artifact");

  static ConfigurationType fromValue(String value) => switch (value) {
    "File" => .valueFile,
    "Artifact" => .valueArtifact,
    _ => throw ArgumentError('Unknown ConfigurationType value: $value'),
  };
}
