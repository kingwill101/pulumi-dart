import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact source. The source where the artifacts are downloaded from.
enum ArtifactSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCache("Cache"),
  valueDirect("Direct");

  static ArtifactSource fromValue(String value) => switch (value) {
    "Cache" => .valueCache,
    "Direct" => .valueDirect,
    _ => throw ArgumentError('Unknown ArtifactSource value: $value'),
  };
}
