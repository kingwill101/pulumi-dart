import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of the DynamicFacet feature. Defaults to Mode.DISABLED if it's unset.
enum GoogleCloudRetailV2betaSearchRequestDynamicFacetSpecMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  enabled("ENABLED");

  static GoogleCloudRetailV2betaSearchRequestDynamicFacetSpecMode fromValue(
    String value,
  ) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "DISABLED" => .disabled,
    "ENABLED" => .enabled,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRetailV2betaSearchRequestDynamicFacetSpecMode value: $value',
    ),
  };
}
