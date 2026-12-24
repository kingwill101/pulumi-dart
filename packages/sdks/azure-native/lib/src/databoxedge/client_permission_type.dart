import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of access to be allowed for the client.
enum ClientPermissionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoAccess("NoAccess"),
  valueReadOnly("ReadOnly"),
  valueReadWrite("ReadWrite");

  static ClientPermissionType fromValue(String value) => switch (value) {
    "NoAccess" => .valueNoAccess,
    "ReadOnly" => .valueReadOnly,
    "ReadWrite" => .valueReadWrite,
    _ => throw ArgumentError('Unknown ClientPermissionType value: $value'),
  };
}
