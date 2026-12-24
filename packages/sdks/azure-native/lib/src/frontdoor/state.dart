import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the Experiment
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static State fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
