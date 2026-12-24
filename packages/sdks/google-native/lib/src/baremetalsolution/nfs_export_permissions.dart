import 'package:pulumi/pulumi.dart' as pulumi;

/// Export permissions.
enum NfsExportPermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  permissionsUnspecified("PERMISSIONS_UNSPECIFIED"),
  readOnly("READ_ONLY"),
  readWrite("READ_WRITE");

  static NfsExportPermissions fromValue(String value) => switch (value) {
    "PERMISSIONS_UNSPECIFIED" => .permissionsUnspecified,
    "READ_ONLY" => .readOnly,
    "READ_WRITE" => .readWrite,
    _ => throw ArgumentError('Unknown NfsExportPermissions value: $value'),
  };
}
