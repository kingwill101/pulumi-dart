import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact type.
enum AzureOperatorNexusArtifactType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueImageFile("ImageFile"),
  valueArmTemplate("ArmTemplate");

  static AzureOperatorNexusArtifactType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "ImageFile" => .valueImageFile,
        "ArmTemplate" => .valueArmTemplate,
        _ => throw ArgumentError(
          'Unknown AzureOperatorNexusArtifactType value: $value',
        ),
      };
}
