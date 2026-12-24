import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag indicating whether subvolume operations are enabled on the volume
enum EnableSubvolumes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static EnableSubvolumes fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown EnableSubvolumes value: $value'),
  };
}
