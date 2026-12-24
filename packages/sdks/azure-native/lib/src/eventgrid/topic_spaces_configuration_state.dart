import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicate if Topic Spaces Configuration is enabled for the namespace. Default is Disabled.
enum TopicSpacesConfigurationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static TopicSpacesConfigurationState fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown TopicSpacesConfigurationState value: $value',
        ),
      };
}
