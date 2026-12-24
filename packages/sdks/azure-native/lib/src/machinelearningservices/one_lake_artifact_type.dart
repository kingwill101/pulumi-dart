import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] OneLake artifact type
enum OneLakeArtifactType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lakeHouse("LakeHouse");

  static OneLakeArtifactType fromValue(String value) => switch (value) {
    "LakeHouse" => .lakeHouse,
    _ => throw ArgumentError('Unknown OneLakeArtifactType value: $value'),
  };
}
