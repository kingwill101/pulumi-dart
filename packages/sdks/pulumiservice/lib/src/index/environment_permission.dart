import 'package:pulumi/pulumi.dart' as pulumi;

enum EnvironmentPermission(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("none"),
  valueRead("read"),
  valueOpen("open"),
  valueWrite("write"),
  valueAdmin("admin");

  static EnvironmentPermission fromValue(String value) => switch (value) {
    "none" => .valueNone,
    "read" => .valueRead,
    "open" => .valueOpen,
    "write" => .valueWrite,
    "admin" => .valueAdmin,
    _ => throw ArgumentError('Unknown EnvironmentPermission value: $value'),
  };
}
