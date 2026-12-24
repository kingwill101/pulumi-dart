import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the feature to stop the Dev Box on disconnect once the grace period has lapsed is enabled.
enum StopOnDisconnectEnableStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static StopOnDisconnectEnableStatus fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown StopOnDisconnectEnableStatus value: $value',
        ),
      };
}
