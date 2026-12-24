import 'package:pulumi/pulumi.dart' as pulumi;

/// The data replication scenario handled by this FlowProfile. Please not, that this value cannot be updated after creation.
enum DataClassType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  messaging("Messaging"),
  aPI("API"),
  stream("Stream"),
  files("Files"),
  softwareArtifacts("SoftwareArtifacts"),
  complex("Complex");

  static DataClassType fromValue(String value) => switch (value) {
    "Messaging" => .messaging,
    "API" => .aPI,
    "Stream" => .stream,
    "Files" => .files,
    "SoftwareArtifacts" => .softwareArtifacts,
    "Complex" => .complex,
    _ => throw ArgumentError('Unknown DataClassType value: $value'),
  };
}
