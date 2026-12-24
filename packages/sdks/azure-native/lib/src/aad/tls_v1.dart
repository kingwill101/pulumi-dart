import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not TlsV1 is enabled or disabled.
enum TlsV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static TlsV1 fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown TlsV1 value: $value'),
  };
}
