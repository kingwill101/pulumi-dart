import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of a locality load-balancing policy. Valid values include ROUND_ROBIN and, for Java clients, LEAST_REQUEST. For information about these values, see the description of localityLbPolicy. Do not specify the same policy more than once for a backend. If you do, the configuration is rejected.
enum BackendServiceLocalityLoadBalancingPolicyConfigPolicyNameComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  invalidLbPolicy("INVALID_LB_POLICY"),
  leastRequest("LEAST_REQUEST"),
  maglev("MAGLEV"),
  originalDestination("ORIGINAL_DESTINATION"),
  random("RANDOM"),
  ringHash("RING_HASH"),
  roundRobin("ROUND_ROBIN"),
  weightedMaglev("WEIGHTED_MAGLEV");

  static BackendServiceLocalityLoadBalancingPolicyConfigPolicyNameComputeBeta
  fromValue(String value) => switch (value) {
    "INVALID_LB_POLICY" => .invalidLbPolicy,
    "LEAST_REQUEST" => .leastRequest,
    "MAGLEV" => .maglev,
    "ORIGINAL_DESTINATION" => .originalDestination,
    "RANDOM" => .random,
    "RING_HASH" => .ringHash,
    "ROUND_ROBIN" => .roundRobin,
    "WEIGHTED_MAGLEV" => .weightedMaglev,
    _ => throw ArgumentError(
      'Unknown BackendServiceLocalityLoadBalancingPolicyConfigPolicyNameComputeBeta value: $value',
    ),
  };
}
