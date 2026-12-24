import 'package:pulumi/pulumi.dart' as pulumi;

/// The log type that this config enables.
enum GoogleIamV1AuditLogConfigLogTypeDnsV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logTypeUnspecified("LOG_TYPE_UNSPECIFIED"),
  adminRead("ADMIN_READ"),
  dataWrite("DATA_WRITE"),
  dataRead("DATA_READ");

  static GoogleIamV1AuditLogConfigLogTypeDnsV1beta2 fromValue(String value) =>
      switch (value) {
        "LOG_TYPE_UNSPECIFIED" => .logTypeUnspecified,
        "ADMIN_READ" => .adminRead,
        "DATA_WRITE" => .dataWrite,
        "DATA_READ" => .dataRead,
        _ => throw ArgumentError(
          'Unknown GoogleIamV1AuditLogConfigLogTypeDnsV1beta2 value: $value',
        ),
      };
}
