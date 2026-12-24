import 'package:pulumi/pulumi.dart' as pulumi;

/// Which load balancer type is installed for Cloud Run.
enum CloudRunConfigLoadBalancerTypeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  loadBalancerTypeUnspecified("LOAD_BALANCER_TYPE_UNSPECIFIED"),
  loadBalancerTypeExternal("LOAD_BALANCER_TYPE_EXTERNAL"),
  loadBalancerTypeInternal("LOAD_BALANCER_TYPE_INTERNAL");

  static CloudRunConfigLoadBalancerTypeContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "LOAD_BALANCER_TYPE_UNSPECIFIED" => .loadBalancerTypeUnspecified,
    "LOAD_BALANCER_TYPE_EXTERNAL" => .loadBalancerTypeExternal,
    "LOAD_BALANCER_TYPE_INTERNAL" => .loadBalancerTypeInternal,
    _ => throw ArgumentError(
      'Unknown CloudRunConfigLoadBalancerTypeContainerV1beta1 value: $value',
    ),
  };
}
