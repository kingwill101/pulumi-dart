import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not ChannelBinding is enabled or disabled.
enum ChannelBinding(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ChannelBinding fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ChannelBinding value: $value'),
  };
}
