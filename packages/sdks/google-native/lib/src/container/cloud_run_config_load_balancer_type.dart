import 'package:pulumi/pulumi.dart' as pulumi;

/// Which load balancer type is installed for Cloud Run.
enum CloudRunConfigLoadBalancerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancerTypeUnspecified("LOAD_BALANCER_TYPE_UNSPECIFIED"),
  loadBalancerTypeExternal("LOAD_BALANCER_TYPE_EXTERNAL"),
  loadBalancerTypeInternal("LOAD_BALANCER_TYPE_INTERNAL");

  static CloudRunConfigLoadBalancerType fromValue(String value) =>
      switch (value) {
        "LOAD_BALANCER_TYPE_UNSPECIFIED" => .loadBalancerTypeUnspecified,
        "LOAD_BALANCER_TYPE_EXTERNAL" => .loadBalancerTypeExternal,
        "LOAD_BALANCER_TYPE_INTERNAL" => .loadBalancerTypeInternal,
        _ => throw ArgumentError(
          'Unknown CloudRunConfigLoadBalancerType value: $value',
        ),
      };
}
