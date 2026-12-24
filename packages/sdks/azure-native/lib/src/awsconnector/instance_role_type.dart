import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceRoleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cORE("CORE"),
  mASTER("MASTER"),
  tASK("TASK");

  static InstanceRoleType fromValue(String value) => switch (value) {
    "CORE" => .cORE,
    "MASTER" => .mASTER,
    "TASK" => .tASK,
    _ => throw ArgumentError('Unknown InstanceRoleType value: $value'),
  };
}
