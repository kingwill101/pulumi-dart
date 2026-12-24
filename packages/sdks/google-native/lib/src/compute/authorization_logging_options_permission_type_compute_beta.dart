import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum AuthorizationLoggingOptionsPermissionTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  adminRead("ADMIN_READ"),
  adminWrite("ADMIN_WRITE"),
  dataRead("DATA_READ"),
  dataWrite("DATA_WRITE"),
  permissionTypeUnspecified("PERMISSION_TYPE_UNSPECIFIED");

  static AuthorizationLoggingOptionsPermissionTypeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ADMIN_READ" => .adminRead,
    "ADMIN_WRITE" => .adminWrite,
    "DATA_READ" => .dataRead,
    "DATA_WRITE" => .dataWrite,
    "PERMISSION_TYPE_UNSPECIFIED" => .permissionTypeUnspecified,
    _ => throw ArgumentError(
      'Unknown AuthorizationLoggingOptionsPermissionTypeComputeBeta value: $value',
    ),
  };
}
