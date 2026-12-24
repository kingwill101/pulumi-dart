import 'package:pulumi/pulumi.dart' as pulumi;

/// Mount permissions.
enum AllowedClientMountPermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mountPermissionsUnspecified("MOUNT_PERMISSIONS_UNSPECIFIED"),
  read("READ"),
  readWrite("READ_WRITE");

  static AllowedClientMountPermissions fromValue(String value) =>
      switch (value) {
        "MOUNT_PERMISSIONS_UNSPECIFIED" => .mountPermissionsUnspecified,
        "READ" => .read,
        "READ_WRITE" => .readWrite,
        _ => throw ArgumentError(
          'Unknown AllowedClientMountPermissions value: $value',
        ),
      };
}
