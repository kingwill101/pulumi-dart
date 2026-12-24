import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the load balancer type. A backend service created for one type of load balancer cannot be used with another. For more information, refer to Choosing a load balancer.
enum BackendServiceLoadBalancingSchemeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  external("EXTERNAL"),
  externalManaged("EXTERNAL_MANAGED"),
  internal("INTERNAL"),
  internalManaged("INTERNAL_MANAGED"),
  internalSelfManaged("INTERNAL_SELF_MANAGED"),
  invalidLoadBalancingScheme("INVALID_LOAD_BALANCING_SCHEME");

  static BackendServiceLoadBalancingSchemeComputeBeta fromValue(String value) =>
      switch (value) {
        "EXTERNAL" => .external,
        "EXTERNAL_MANAGED" => .externalManaged,
        "INTERNAL" => .internal,
        "INTERNAL_MANAGED" => .internalManaged,
        "INTERNAL_SELF_MANAGED" => .internalSelfManaged,
        "INVALID_LOAD_BALANCING_SCHEME" => .invalidLoadBalancingScheme,
        _ => throw ArgumentError(
          'Unknown BackendServiceLoadBalancingSchemeComputeBeta value: $value',
        ),
      };
}
