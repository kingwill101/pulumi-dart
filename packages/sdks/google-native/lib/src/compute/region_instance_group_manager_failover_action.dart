import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to perform in case of zone failure. Only one value is supported, NO_FAILOVER. The default is NO_FAILOVER.
enum RegionInstanceGroupManagerFailoverAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noFailover("NO_FAILOVER"),
  unknown("UNKNOWN");

  static RegionInstanceGroupManagerFailoverAction fromValue(String value) =>
      switch (value) {
        "NO_FAILOVER" => .noFailover,
        "UNKNOWN" => .unknown,
        _ => throw ArgumentError(
          'Unknown RegionInstanceGroupManagerFailoverAction value: $value',
        ),
      };
}
