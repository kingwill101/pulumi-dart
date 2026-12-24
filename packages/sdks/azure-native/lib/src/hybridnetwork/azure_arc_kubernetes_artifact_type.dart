import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact type.
enum AzureArcKubernetesArtifactType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueHelmPackage("HelmPackage");

  static AzureArcKubernetesArtifactType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "HelmPackage" => .valueHelmPackage,
        _ => throw ArgumentError(
          'Unknown AzureArcKubernetesArtifactType value: $value',
        ),
      };
}
