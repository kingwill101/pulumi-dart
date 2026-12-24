import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum LogConfigCloudAuditOptionsLogNameComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  adminActivity("ADMIN_ACTIVITY"),
  dataAccess("DATA_ACCESS"),
  unspecifiedLogName("UNSPECIFIED_LOG_NAME");

  static LogConfigCloudAuditOptionsLogNameComputeBeta fromValue(String value) =>
      switch (value) {
        "ADMIN_ACTIVITY" => .adminActivity,
        "DATA_ACCESS" => .dataAccess,
        "UNSPECIFIED_LOG_NAME" => .unspecifiedLogName,
        _ => throw ArgumentError(
          'Unknown LogConfigCloudAuditOptionsLogNameComputeBeta value: $value',
        ),
      };
}
