import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of analysis that is handled by this discovery.
enum DiscoveryAnalysisKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kindUnspecified("KIND_UNSPECIFIED"),
  packageVulnerability("PACKAGE_VULNERABILITY"),
  buildDetails("BUILD_DETAILS"),
  imageBasis("IMAGE_BASIS"),
  packageManager("PACKAGE_MANAGER"),
  deployable("DEPLOYABLE"),
  discovery("DISCOVERY"),
  attestationAuthority("ATTESTATION_AUTHORITY"),
  upgrade("UPGRADE"),
  compliance("COMPLIANCE"),
  sbom("SBOM"),
  spdxPackage("SPDX_PACKAGE"),
  spdxFile("SPDX_FILE"),
  spdxRelationship("SPDX_RELATIONSHIP"),
  dsseAttestation("DSSE_ATTESTATION"),
  vulnerabilityAssessment("VULNERABILITY_ASSESSMENT"),
  sbomReference("SBOM_REFERENCE");

  static DiscoveryAnalysisKind fromValue(String value) => switch (value) {
    "KIND_UNSPECIFIED" => .kindUnspecified,
    "PACKAGE_VULNERABILITY" => .packageVulnerability,
    "BUILD_DETAILS" => .buildDetails,
    "IMAGE_BASIS" => .imageBasis,
    "PACKAGE_MANAGER" => .packageManager,
    "DEPLOYABLE" => .deployable,
    "DISCOVERY" => .discovery,
    "ATTESTATION_AUTHORITY" => .attestationAuthority,
    "UPGRADE" => .upgrade,
    "COMPLIANCE" => .compliance,
    "SBOM" => .sbom,
    "SPDX_PACKAGE" => .spdxPackage,
    "SPDX_FILE" => .spdxFile,
    "SPDX_RELATIONSHIP" => .spdxRelationship,
    "DSSE_ATTESTATION" => .dsseAttestation,
    "VULNERABILITY_ASSESSMENT" => .vulnerabilityAssessment,
    "SBOM_REFERENCE" => .sbomReference,
    _ => throw ArgumentError('Unknown DiscoveryAnalysisKind value: $value'),
  };
}
