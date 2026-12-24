import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired datapath provider for the cluster.
enum ClusterUpdateDesiredDatapathProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  datapathProviderUnspecified("DATAPATH_PROVIDER_UNSPECIFIED"),
  legacyDatapath("LEGACY_DATAPATH"),
  advancedDatapath("ADVANCED_DATAPATH");

  static ClusterUpdateDesiredDatapathProvider fromValue(String value) =>
      switch (value) {
        "DATAPATH_PROVIDER_UNSPECIFIED" => .datapathProviderUnspecified,
        "LEGACY_DATAPATH" => .legacyDatapath,
        "ADVANCED_DATAPATH" => .advancedDatapath,
        _ => throw ArgumentError(
          'Unknown ClusterUpdateDesiredDatapathProvider value: $value',
        ),
      };
}
