import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The kind of analysis that is handled by this discovery.
enum DiscoveryNoteAnalysisKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noteKindUnspecified("NOTE_KIND_UNSPECIFIED"),
  vulnerability("VULNERABILITY"),
  build("BUILD"),
  image("IMAGE"),
  package("PACKAGE"),
  deployment("DEPLOYMENT"),
  discovery("DISCOVERY"),
  attestation("ATTESTATION"),
  upgrade("UPGRADE"),
  compliance("COMPLIANCE"),
  dsseAttestation("DSSE_ATTESTATION"),
  vulnerabilityAssessment("VULNERABILITY_ASSESSMENT"),
  sbomReference("SBOM_REFERENCE");

  static DiscoveryNoteAnalysisKind fromValue(String value) => switch (value) {
    "NOTE_KIND_UNSPECIFIED" => .noteKindUnspecified,
    "VULNERABILITY" => .vulnerability,
    "BUILD" => .build,
    "IMAGE" => .image,
    "PACKAGE" => .package,
    "DEPLOYMENT" => .deployment,
    "DISCOVERY" => .discovery,
    "ATTESTATION" => .attestation,
    "UPGRADE" => .upgrade,
    "COMPLIANCE" => .compliance,
    "DSSE_ATTESTATION" => .dsseAttestation,
    "VULNERABILITY_ASSESSMENT" => .vulnerabilityAssessment,
    "SBOM_REFERENCE" => .sbomReference,
    _ => throw ArgumentError('Unknown DiscoveryNoteAnalysisKind value: $value'),
  };
}
