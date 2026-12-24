import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the plugin
enum DevToolPortalFeatureState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DevToolPortalFeatureState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DevToolPortalFeatureState value: $value'),
  };
}
