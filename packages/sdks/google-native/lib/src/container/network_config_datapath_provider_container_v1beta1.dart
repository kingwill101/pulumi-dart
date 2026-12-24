import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired datapath provider for this cluster. By default, uses the IPTables-based kube-proxy implementation.
enum NetworkConfigDatapathProviderContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  datapathProviderUnspecified("DATAPATH_PROVIDER_UNSPECIFIED"),
  legacyDatapath("LEGACY_DATAPATH"),
  advancedDatapath("ADVANCED_DATAPATH");

  static NetworkConfigDatapathProviderContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "DATAPATH_PROVIDER_UNSPECIFIED" => .datapathProviderUnspecified,
    "LEGACY_DATAPATH" => .legacyDatapath,
    "ADVANCED_DATAPATH" => .advancedDatapath,
    _ => throw ArgumentError(
      'Unknown NetworkConfigDatapathProviderContainerV1beta1 value: $value',
    ),
  };
}
