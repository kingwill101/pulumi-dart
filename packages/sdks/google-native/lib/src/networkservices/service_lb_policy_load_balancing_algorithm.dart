import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of load balancing algorithm to be used. The default behavior is WATERFALL_BY_REGION.
enum ServiceLbPolicyLoadBalancingAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancingAlgorithmUnspecified("LOAD_BALANCING_ALGORITHM_UNSPECIFIED"),
  sprayToWorld("SPRAY_TO_WORLD"),
  sprayToRegion("SPRAY_TO_REGION"),
  waterfallByRegion("WATERFALL_BY_REGION"),
  waterfallByZone("WATERFALL_BY_ZONE");

  static ServiceLbPolicyLoadBalancingAlgorithm fromValue(String value) =>
      switch (value) {
        "LOAD_BALANCING_ALGORITHM_UNSPECIFIED" =>
          .loadBalancingAlgorithmUnspecified,
        "SPRAY_TO_WORLD" => .sprayToWorld,
        "SPRAY_TO_REGION" => .sprayToRegion,
        "WATERFALL_BY_REGION" => .waterfallByRegion,
        "WATERFALL_BY_ZONE" => .waterfallByZone,
        _ => throw ArgumentError(
          'Unknown ServiceLbPolicyLoadBalancingAlgorithm value: $value',
        ),
      };
}
