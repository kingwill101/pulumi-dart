import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired startup behavior during the ramp up period for personal vms in the hostpool.
enum StartupBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueWithAssignedUser("WithAssignedUser"),
  valueAll("All");

  static StartupBehavior fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "WithAssignedUser" => .valueWithAssignedUser,
    "All" => .valueAll,
    _ => throw ArgumentError('Unknown StartupBehavior value: $value'),
  };
}
