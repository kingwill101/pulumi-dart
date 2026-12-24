import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not NtlmV1 is enabled or disabled.
enum NtlmV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static NtlmV1 fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown NtlmV1 value: $value'),
  };
}
