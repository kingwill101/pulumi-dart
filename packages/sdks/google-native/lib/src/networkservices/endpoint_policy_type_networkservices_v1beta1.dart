import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of endpoint policy. This is primarily used to validate the configuration.
enum EndpointPolicyTypeNetworkservicesV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  endpointPolicyTypeUnspecified("ENDPOINT_POLICY_TYPE_UNSPECIFIED"),
  sidecarProxy("SIDECAR_PROXY"),
  grpcServer("GRPC_SERVER");

  static EndpointPolicyTypeNetworkservicesV1beta1 fromValue(String value) =>
      switch (value) {
        "ENDPOINT_POLICY_TYPE_UNSPECIFIED" => .endpointPolicyTypeUnspecified,
        "SIDECAR_PROXY" => .sidecarProxy,
        "GRPC_SERVER" => .grpcServer,
        _ => throw ArgumentError(
          'Unknown EndpointPolicyTypeNetworkservicesV1beta1 value: $value',
        ),
      };
}
