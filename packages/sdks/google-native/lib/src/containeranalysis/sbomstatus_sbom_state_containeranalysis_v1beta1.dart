import 'package:pulumi/pulumi.dart' as pulumi;

/// The progress of the SBOM generation.
enum SBOMStatusSbomStateContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sbomStateUnspecified("SBOM_STATE_UNSPECIFIED"),
  pending("PENDING"),
  complete("COMPLETE");

  static SBOMStatusSbomStateContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "SBOM_STATE_UNSPECIFIED" => .sbomStateUnspecified,
        "PENDING" => .pending,
        "COMPLETE" => .complete,
        _ => throw ArgumentError(
          'Unknown SBOMStatusSbomStateContaineranalysisV1beta1 value: $value',
        ),
      };
}
