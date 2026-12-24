import 'package:pulumi/pulumi.dart' as pulumi;

/// The log_name to populate in the Cloud Audit Record.
enum CloudAuditOptionsLogNameGameservicesV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedLogName("UNSPECIFIED_LOG_NAME"),
  adminActivity("ADMIN_ACTIVITY"),
  dataAccess("DATA_ACCESS");

  static CloudAuditOptionsLogNameGameservicesV1beta fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED_LOG_NAME" => .unspecifiedLogName,
        "ADMIN_ACTIVITY" => .adminActivity,
        "DATA_ACCESS" => .dataAccess,
        _ => throw ArgumentError(
          'Unknown CloudAuditOptionsLogNameGameservicesV1beta value: $value',
        ),
      };
}
