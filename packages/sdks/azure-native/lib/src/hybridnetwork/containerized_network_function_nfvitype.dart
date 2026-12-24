import 'package:pulumi/pulumi.dart' as pulumi;

/// The network function type.
enum ContainerizedNetworkFunctionNFVIType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAzureArcKubernetes("AzureArcKubernetes");

  static ContainerizedNetworkFunctionNFVIType fromValue(String value) =>
      switch (value) {
        "Unknown" => .valueUnknown,
        "AzureArcKubernetes" => .valueAzureArcKubernetes,
        _ => throw ArgumentError(
          'Unknown ContainerizedNetworkFunctionNFVIType value: $value',
        ),
      };
}
