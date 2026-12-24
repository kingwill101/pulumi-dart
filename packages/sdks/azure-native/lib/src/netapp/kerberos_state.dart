import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe if a cache is Kerberos enabled.
enum KerberosState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static KerberosState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown KerberosState value: $value'),
  };
}
