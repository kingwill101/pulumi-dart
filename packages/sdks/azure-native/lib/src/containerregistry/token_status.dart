import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the token example enabled or disabled.
enum TokenStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static TokenStatus fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown TokenStatus value: $value'),
  };
}
