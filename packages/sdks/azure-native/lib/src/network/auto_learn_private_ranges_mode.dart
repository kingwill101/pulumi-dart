import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation mode for automatically learning private ranges to not be SNAT
enum AutoLearnPrivateRangesMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static AutoLearnPrivateRangesMode fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown AutoLearnPrivateRangesMode value: $value',
    ),
  };
}
