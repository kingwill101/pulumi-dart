import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact type.
enum AzureCoreArtifactType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueVhdImageFile("VhdImageFile"),
  valueArmTemplate("ArmTemplate");

  static AzureCoreArtifactType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "VhdImageFile" => .valueVhdImageFile,
    "ArmTemplate" => .valueArmTemplate,
    _ => throw ArgumentError('Unknown AzureCoreArtifactType value: $value'),
  };
}
