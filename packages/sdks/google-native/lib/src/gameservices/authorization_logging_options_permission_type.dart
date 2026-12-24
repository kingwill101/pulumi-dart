import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the permission that was checked.
enum AuthorizationLoggingOptionsPermissionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  permissionTypeUnspecified("PERMISSION_TYPE_UNSPECIFIED"),
  adminRead("ADMIN_READ"),
  adminWrite("ADMIN_WRITE"),
  dataRead("DATA_READ"),
  dataWrite("DATA_WRITE");

  static AuthorizationLoggingOptionsPermissionType fromValue(String value) =>
      switch (value) {
        "PERMISSION_TYPE_UNSPECIFIED" => .permissionTypeUnspecified,
        "ADMIN_READ" => .adminRead,
        "ADMIN_WRITE" => .adminWrite,
        "DATA_READ" => .dataRead,
        "DATA_WRITE" => .dataWrite,
        _ => throw ArgumentError(
          'Unknown AuthorizationLoggingOptionsPermissionType value: $value',
        ),
      };
}
