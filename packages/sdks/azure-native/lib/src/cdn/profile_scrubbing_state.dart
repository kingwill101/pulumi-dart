import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the log scrubbing config. Default value is Enabled.
enum ProfileScrubbingState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ProfileScrubbingState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ProfileScrubbingState value: $value'),
  };
}
