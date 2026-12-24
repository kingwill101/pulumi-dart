import 'package:pulumi/pulumi.dart' as pulumi;

/// Endpoints rollout strategy. If FIXED, config_id must be specified. If MANAGED, config_id must be omitted.
enum EndpointsApiServiceRolloutStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedRolloutStrategy("UNSPECIFIED_ROLLOUT_STRATEGY"),
  fixed("FIXED"),
  managed("MANAGED");

  static EndpointsApiServiceRolloutStrategy fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED_ROLLOUT_STRATEGY" => .unspecifiedRolloutStrategy,
        "FIXED" => .fixed,
        "MANAGED" => .managed,
        _ => throw ArgumentError(
          'Unknown EndpointsApiServiceRolloutStrategy value: $value',
        ),
      };
}
