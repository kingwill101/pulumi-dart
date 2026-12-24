import 'package:pulumi/pulumi.dart' as pulumi;

/// Node OS Upgrade Channel. Manner in which the OS on your nodes is updated. The default is NodeImage.
enum NodeOSUpgradeChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueUnmanaged("Unmanaged"),
  valueNodeImage("NodeImage"),
  valueSecurityPatch("SecurityPatch");

  static NodeOSUpgradeChannel fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Unmanaged" => .valueUnmanaged,
    "NodeImage" => .valueNodeImage,
    "SecurityPatch" => .valueSecurityPatch,
    _ => throw ArgumentError('Unknown NodeOSUpgradeChannel value: $value'),
  };
}
