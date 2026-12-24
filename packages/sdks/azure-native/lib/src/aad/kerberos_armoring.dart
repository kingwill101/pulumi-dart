import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not KerberosArmoring is enabled or disabled.
enum KerberosArmoring(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static KerberosArmoring fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown KerberosArmoring value: $value'),
  };
}
