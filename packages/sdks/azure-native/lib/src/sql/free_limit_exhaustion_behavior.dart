import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the behavior when monthly free limits are exhausted for the free database.
///
/// AutoPause: The database will be auto paused upon exhaustion of free limits for remainder of the month.
///
/// BillForUsage: The database will continue to be online upon exhaustion of free limits and any overage will be billed.
enum FreeLimitExhaustionBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutoPause("AutoPause"),
  valueBillOverUsage("BillOverUsage");

  static FreeLimitExhaustionBehavior fromValue(String value) => switch (value) {
    "AutoPause" => .valueAutoPause,
    "BillOverUsage" => .valueBillOverUsage,
    _ => throw ArgumentError(
      'Unknown FreeLimitExhaustionBehavior value: $value',
    ),
  };
}
