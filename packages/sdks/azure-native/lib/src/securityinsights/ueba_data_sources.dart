import 'package:pulumi/pulumi.dart' as pulumi;

/// The data source that enriched by ueba.
enum UebaDataSources(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuditLogs("AuditLogs"),
  valueAzureActivity("AzureActivity"),
  valueSecurityEvent("SecurityEvent"),
  valueSigninLogs("SigninLogs");

  static UebaDataSources fromValue(String value) => switch (value) {
    "AuditLogs" => .valueAuditLogs,
    "AzureActivity" => .valueAzureActivity,
    "SecurityEvent" => .valueSecurityEvent,
    "SigninLogs" => .valueSigninLogs,
    _ => throw ArgumentError('Unknown UebaDataSources value: $value'),
  };
}
