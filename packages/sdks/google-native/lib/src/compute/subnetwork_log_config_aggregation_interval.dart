import 'package:pulumi/pulumi.dart' as pulumi;

/// Can only be specified if VPC flow logging for this subnetwork is enabled. Toggles the aggregation interval for collecting flow logs. Increasing the interval time will reduce the amount of generated flow logs for long lasting connections. Default is an interval of 5 seconds per connection.
enum SubnetworkLogConfigAggregationInterval(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  interval10Min("INTERVAL_10_MIN"),
  interval15Min("INTERVAL_15_MIN"),
  interval1Min("INTERVAL_1_MIN"),
  interval30Sec("INTERVAL_30_SEC"),
  interval5Min("INTERVAL_5_MIN"),
  interval5Sec("INTERVAL_5_SEC");

  static SubnetworkLogConfigAggregationInterval fromValue(String value) =>
      switch (value) {
        "INTERVAL_10_MIN" => .interval10Min,
        "INTERVAL_15_MIN" => .interval15Min,
        "INTERVAL_1_MIN" => .interval1Min,
        "INTERVAL_30_SEC" => .interval30Sec,
        "INTERVAL_5_MIN" => .interval5Min,
        "INTERVAL_5_SEC" => .interval5Sec,
        _ => throw ArgumentError(
          'Unknown SubnetworkLogConfigAggregationInterval value: $value',
        ),
      };
}
