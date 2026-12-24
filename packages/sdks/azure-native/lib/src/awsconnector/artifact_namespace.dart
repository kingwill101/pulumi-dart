import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ArtifactNamespace(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bUILDID("BUILD_ID"),
  nONE("NONE");

  static ArtifactNamespace fromValue(String value) => switch (value) {
    "BUILD_ID" => .bUILDID,
    "NONE" => .nONE,
    _ => throw ArgumentError('Unknown ArtifactNamespace value: $value'),
  };
}
