import 'package:pulumi/pulumi.dart' as pulumi;

/// The progress of the SBOM generation.
enum SBOMStatusSbomState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sbomStateUnspecified("SBOM_STATE_UNSPECIFIED"),
  pending("PENDING"),
  complete("COMPLETE");

  static SBOMStatusSbomState fromValue(String value) => switch (value) {
    "SBOM_STATE_UNSPECIFIED" => .sbomStateUnspecified,
    "PENDING" => .pending,
    "COMPLETE" => .complete,
    _ => throw ArgumentError('Unknown SBOMStatusSbomState value: $value'),
  };
}
