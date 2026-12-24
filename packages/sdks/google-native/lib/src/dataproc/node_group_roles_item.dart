import 'package:pulumi/pulumi.dart' as pulumi;

enum NodeGroupRolesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roleUnspecified("ROLE_UNSPECIFIED"),
  driver("DRIVER");

  static NodeGroupRolesItem fromValue(String value) => switch (value) {
    "ROLE_UNSPECIFIED" => .roleUnspecified,
    "DRIVER" => .driver,
    _ => throw ArgumentError('Unknown NodeGroupRolesItem value: $value'),
  };
}
