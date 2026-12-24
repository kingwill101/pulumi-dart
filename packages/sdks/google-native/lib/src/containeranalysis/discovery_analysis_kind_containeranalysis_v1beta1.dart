import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The kind of analysis that is handled by this discovery.
enum DiscoveryAnalysisKindContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  noteKindUnspecified("NOTE_KIND_UNSPECIFIED"),
  vulnerability("VULNERABILITY"),
  build("BUILD"),
  image("IMAGE"),
  package("PACKAGE"),
  deployment("DEPLOYMENT"),
  discovery("DISCOVERY"),
  attestation("ATTESTATION"),
  intoto("INTOTO"),
  sbom("SBOM"),
  spdxPackage("SPDX_PACKAGE"),
  spdxFile("SPDX_FILE"),
  spdxRelationship("SPDX_RELATIONSHIP"),
  vulnerabilityAssessment("VULNERABILITY_ASSESSMENT"),
  sbomReference("SBOM_REFERENCE");

  static DiscoveryAnalysisKindContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "NOTE_KIND_UNSPECIFIED" => .noteKindUnspecified,
    "VULNERABILITY" => .vulnerability,
    "BUILD" => .build,
    "IMAGE" => .image,
    "PACKAGE" => .package,
    "DEPLOYMENT" => .deployment,
    "DISCOVERY" => .discovery,
    "ATTESTATION" => .attestation,
    "INTOTO" => .intoto,
    "SBOM" => .sbom,
    "SPDX_PACKAGE" => .spdxPackage,
    "SPDX_FILE" => .spdxFile,
    "SPDX_RELATIONSHIP" => .spdxRelationship,
    "VULNERABILITY_ASSESSMENT" => .vulnerabilityAssessment,
    "SBOM_REFERENCE" => .sbomReference,
    _ => throw ArgumentError(
      'Unknown DiscoveryAnalysisKindContaineranalysisV1beta1 value: $value',
    ),
  };
}
