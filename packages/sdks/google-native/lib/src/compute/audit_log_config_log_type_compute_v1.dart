import 'package:pulumi/pulumi.dart' as pulumi;

/// The log type that this config enables.
enum AuditLogConfigLogTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  adminRead("ADMIN_READ"),
  dataRead("DATA_READ"),
  dataWrite("DATA_WRITE"),
  logTypeUnspecified("LOG_TYPE_UNSPECIFIED");

  static AuditLogConfigLogTypeComputeV1 fromValue(String value) =>
      switch (value) {
        "ADMIN_READ" => .adminRead,
        "DATA_READ" => .dataRead,
        "DATA_WRITE" => .dataWrite,
        "LOG_TYPE_UNSPECIFIED" => .logTypeUnspecified,
        _ => throw ArgumentError(
          'Unknown AuditLogConfigLogTypeComputeV1 value: $value',
        ),
      };
}
