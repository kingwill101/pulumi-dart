import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact type.
enum ArtifactType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueOCIArtifact("OCIArtifact"),
  valueVhdImageFile("VhdImageFile"),
  valueArmTemplate("ArmTemplate"),
  valueImageFile("ImageFile");

  static ArtifactType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "OCIArtifact" => .valueOCIArtifact,
    "VhdImageFile" => .valueVhdImageFile,
    "ArmTemplate" => .valueArmTemplate,
    "ImageFile" => .valueImageFile,
    _ => throw ArgumentError('Unknown ArtifactType value: $value'),
  };
}
