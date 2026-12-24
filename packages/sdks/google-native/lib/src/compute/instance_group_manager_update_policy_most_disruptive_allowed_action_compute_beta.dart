import 'package:pulumi/pulumi.dart' as pulumi;

/// Most disruptive action that is allowed to be taken on an instance. You can specify either NONE to forbid any actions, REFRESH to avoid restarting the VM and to limit disruption as much as possible. RESTART to allow actions that can be applied without instance replacing or REPLACE to allow all possible actions. If the Updater determines that the minimal update action needed is more disruptive than most disruptive allowed action you specify it will not perform the update at all.
enum InstanceGroupManagerUpdatePolicyMostDisruptiveAllowedActionComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  none("NONE"),
  refresh("REFRESH"),
  replace("REPLACE"),
  restart("RESTART");

  static InstanceGroupManagerUpdatePolicyMostDisruptiveAllowedActionComputeBeta
  fromValue(String value) => switch (value) {
    "NONE" => .none,
    "REFRESH" => .refresh,
    "REPLACE" => .replace,
    "RESTART" => .restart,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerUpdatePolicyMostDisruptiveAllowedActionComputeBeta value: $value',
    ),
  };
}
