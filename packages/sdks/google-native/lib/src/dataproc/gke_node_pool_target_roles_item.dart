import 'package:pulumi/pulumi.dart' as pulumi;

enum GkeNodePoolTargetRolesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roleUnspecified("ROLE_UNSPECIFIED"),
  default_("DEFAULT"),
  controller("CONTROLLER"),
  sparkDriver("SPARK_DRIVER"),
  sparkExecutor("SPARK_EXECUTOR");

  static GkeNodePoolTargetRolesItem fromValue(String value) => switch (value) {
    "ROLE_UNSPECIFIED" => .roleUnspecified,
    "DEFAULT" => .default_,
    "CONTROLLER" => .controller,
    "SPARK_DRIVER" => .sparkDriver,
    "SPARK_EXECUTOR" => .sparkExecutor,
    _ => throw ArgumentError(
      'Unknown GkeNodePoolTargetRolesItem value: $value',
    ),
  };
}
