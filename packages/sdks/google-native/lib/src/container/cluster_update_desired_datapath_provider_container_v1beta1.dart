import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired datapath provider for the cluster.
enum ClusterUpdateDesiredDatapathProviderContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  datapathProviderUnspecified("DATAPATH_PROVIDER_UNSPECIFIED"),
  legacyDatapath("LEGACY_DATAPATH"),
  advancedDatapath("ADVANCED_DATAPATH");

  static ClusterUpdateDesiredDatapathProviderContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "DATAPATH_PROVIDER_UNSPECIFIED" => .datapathProviderUnspecified,
    "LEGACY_DATAPATH" => .legacyDatapath,
    "ADVANCED_DATAPATH" => .advancedDatapath,
    _ => throw ArgumentError(
      'Unknown ClusterUpdateDesiredDatapathProviderContainerV1beta1 value: $value',
    ),
  };
}
