import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL IaaS Agent least privilege mode.
enum LeastPrivilegeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  notSet("NotSet");

  static LeastPrivilegeMode fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "NotSet" => .notSet,
    _ => throw ArgumentError('Unknown LeastPrivilegeMode value: $value'),
  };
}
