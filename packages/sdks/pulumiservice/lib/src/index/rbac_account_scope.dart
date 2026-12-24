import 'package:pulumi/pulumi.dart' as pulumi;

enum RbacAccountScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  insightsAccountDelete("insights_account:delete"),
  insightsAccountRead("insights_account:read"),
  insightsAccountScan("insights_account:scan"),
  insightsAccountUpdate("insights_account:update"),
  insightsAccountAccessRead("insights_account_access:read"),
  insightsAccountAccessUpdate("insights_account_access:update"),
  insightsAccountScanCancel("insights_account_scan:cancel"),
  insightsAccountScanPause("insights_account_scan:pause"),
  insightsAccountScanRead("insights_account_scan:read"),
  insightsAccountScanResume("insights_account_scan:resume"),
  insightsAccountScanUpdate("insights_account_scan:update");

  static RbacAccountScope fromValue(String value) => switch (value) {
    "insights_account:delete" => .insightsAccountDelete,
    "insights_account:read" => .insightsAccountRead,
    "insights_account:scan" => .insightsAccountScan,
    "insights_account:update" => .insightsAccountUpdate,
    "insights_account_access:read" => .insightsAccountAccessRead,
    "insights_account_access:update" => .insightsAccountAccessUpdate,
    "insights_account_scan:cancel" => .insightsAccountScanCancel,
    "insights_account_scan:pause" => .insightsAccountScanPause,
    "insights_account_scan:read" => .insightsAccountScanRead,
    "insights_account_scan:resume" => .insightsAccountScanResume,
    "insights_account_scan:update" => .insightsAccountScanUpdate,
    _ => throw ArgumentError('Unknown RbacAccountScope value: $value'),
  };
}
