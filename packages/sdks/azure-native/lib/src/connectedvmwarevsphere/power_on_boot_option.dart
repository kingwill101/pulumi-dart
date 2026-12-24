import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the power on boot.
enum PowerOnBootOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static PowerOnBootOption fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PowerOnBootOption value: $value'),
  };
}
