import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the network where the endpoint is located. Applicable only to source endpoint, as destination network type can be inferred from the source.
enum EndpointNetworkTypeNetworkmanagementV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  networkTypeUnspecified("NETWORK_TYPE_UNSPECIFIED"),
  gcpNetwork("GCP_NETWORK"),
  nonGcpNetwork("NON_GCP_NETWORK");

  static EndpointNetworkTypeNetworkmanagementV1beta1 fromValue(String value) =>
      switch (value) {
        "NETWORK_TYPE_UNSPECIFIED" => .networkTypeUnspecified,
        "GCP_NETWORK" => .gcpNetwork,
        "NON_GCP_NETWORK" => .nonGcpNetwork,
        _ => throw ArgumentError(
          'Unknown EndpointNetworkTypeNetworkmanagementV1beta1 value: $value',
        ),
      };
}
