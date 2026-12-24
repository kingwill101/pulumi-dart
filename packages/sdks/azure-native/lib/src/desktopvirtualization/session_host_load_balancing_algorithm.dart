import 'package:pulumi/pulumi.dart' as pulumi;

/// Load balancing algorithm for ramp up period.
enum SessionHostLoadBalancingAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBreadthFirst("BreadthFirst"),
  valueDepthFirst("DepthFirst");

  static SessionHostLoadBalancingAlgorithm fromValue(String value) =>
      switch (value) {
        "BreadthFirst" => .valueBreadthFirst,
        "DepthFirst" => .valueDepthFirst,
        _ => throw ArgumentError(
          'Unknown SessionHostLoadBalancingAlgorithm value: $value',
        ),
      };
}
