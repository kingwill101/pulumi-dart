import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ArtifactPackaging(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nONE("NONE"),
  zIP("ZIP");

  static ArtifactPackaging fromValue(String value) => switch (value) {
    "NONE" => .nONE,
    "ZIP" => .zIP,
    _ => throw ArgumentError('Unknown ArtifactPackaging value: $value'),
  };
}
