import 'package:pulumi/pulumi.dart' as pulumi;

/// The network function type.
enum VirtualNetworkFunctionNFVIType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAzureCore("AzureCore"),
  valueAzureOperatorNexus("AzureOperatorNexus");

  static VirtualNetworkFunctionNFVIType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "AzureCore" => .valueAzureCore,
        "AzureOperatorNexus" => .valueAzureOperatorNexus,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkFunctionNFVIType value: $value',
        ),
      };
}
