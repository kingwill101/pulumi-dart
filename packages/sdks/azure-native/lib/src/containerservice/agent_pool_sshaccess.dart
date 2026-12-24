import 'package:pulumi/pulumi.dart' as pulumi;

/// SSH access method of an agent pool.
enum AgentPoolSSHAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocalUser("LocalUser"),
  valueDisabled("Disabled");

  static AgentPoolSSHAccess fromValue(String value) => switch (value) {
    "LocalUser" => .valueLocalUser,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown AgentPoolSSHAccess value: $value'),
  };
}
