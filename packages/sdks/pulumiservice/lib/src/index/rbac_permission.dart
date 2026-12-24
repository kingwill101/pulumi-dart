import 'package:pulumi/pulumi.dart' as pulumi;

enum RbacPermission(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  read("environment:read"),
  readDecrypt("environment:read_decrypt"),
  open("environment:open"),
  write("environment:write"),
  delete("environment:delete"),
  clone("environment:clone"),
  rotate("environment:rotate");

  static RbacPermission fromValue(String value) => switch (value) {
    "environment:read" => .read,
    "environment:read_decrypt" => .readDecrypt,
    "environment:open" => .open,
    "environment:write" => .write,
    "environment:delete" => .delete,
    "environment:clone" => .clone,
    "environment:rotate" => .rotate,
    _ => throw ArgumentError('Unknown RbacPermission value: $value'),
  };
}
