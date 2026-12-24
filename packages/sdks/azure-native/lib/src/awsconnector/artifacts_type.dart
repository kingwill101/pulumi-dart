import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ArtifactsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cODEPIPELINE("CODEPIPELINE"),
  nOARTIFACTS("NO_ARTIFACTS"),
  s3("S3");

  static ArtifactsType fromValue(String value) => switch (value) {
    "CODEPIPELINE" => .cODEPIPELINE,
    "NO_ARTIFACTS" => .nOARTIFACTS,
    "S3" => .s3,
    _ => throw ArgumentError('Unknown ArtifactsType value: $value'),
  };
}
