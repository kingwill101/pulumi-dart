import 'package:pulumi/pulumi.dart' as pulumi;

/// Site load balancing.
enum SiteLoadBalancing(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWeightedRoundRobin("WeightedRoundRobin"),
  valueLeastRequests("LeastRequests"),
  valueLeastResponseTime("LeastResponseTime"),
  valueWeightedTotalTraffic("WeightedTotalTraffic"),
  valueRequestHash("RequestHash"),
  valuePerSiteRoundRobin("PerSiteRoundRobin"),
  valueLeastRequestsWithTieBreaker("LeastRequestsWithTieBreaker");

  static SiteLoadBalancing fromValue(String value) => switch (value) {
    "WeightedRoundRobin" => .valueWeightedRoundRobin,
    "LeastRequests" => .valueLeastRequests,
    "LeastResponseTime" => .valueLeastResponseTime,
    "WeightedTotalTraffic" => .valueWeightedTotalTraffic,
    "RequestHash" => .valueRequestHash,
    "PerSiteRoundRobin" => .valuePerSiteRoundRobin,
    "LeastRequestsWithTieBreaker" => .valueLeastRequestsWithTieBreaker,
    _ => throw ArgumentError('Unknown SiteLoadBalancing value: $value'),
  };
}
