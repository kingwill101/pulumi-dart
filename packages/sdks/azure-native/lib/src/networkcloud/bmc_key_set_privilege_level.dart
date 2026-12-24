import 'package:pulumi/pulumi.dart' as pulumi;

/// The access level allowed for the users in this key set.
enum BmcKeySetPrivilegeLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReadOnly("ReadOnly"),
  valueAdministrator("Administrator");

  static BmcKeySetPrivilegeLevel fromValue(String value) => switch (value) {
    "ReadOnly" => .valueReadOnly,
    "Administrator" => .valueAdministrator,
    _ => throw ArgumentError('Unknown BmcKeySetPrivilegeLevel value: $value'),
  };
}
