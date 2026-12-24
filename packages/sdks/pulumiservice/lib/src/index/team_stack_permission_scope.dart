import 'package:pulumi/pulumi.dart' as pulumi;

enum TeamStackPermissionScope(@override final int wireValue)
    implements pulumi.PulumiEnum<int> {
  read(101),
  edit(102),
  admin(103);

  static TeamStackPermissionScope fromValue(int value) => switch (value) {
    101 => .read,
    102 => .edit,
    103 => .admin,
    _ => throw ArgumentError('Unknown TeamStackPermissionScope value: $value'),
  };
}
