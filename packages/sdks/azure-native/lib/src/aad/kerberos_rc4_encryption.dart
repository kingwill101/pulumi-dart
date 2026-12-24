import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not KerberosRc4Encryption is enabled or disabled.
enum KerberosRc4Encryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static KerberosRc4Encryption fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown KerberosRc4Encryption value: $value'),
  };
}
