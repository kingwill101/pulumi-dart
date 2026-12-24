import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or set the job state.
enum JobState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueFaulted("Faulted"),
  valueCompleted("Completed");

  static JobState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "Faulted" => .valueFaulted,
    "Completed" => .valueCompleted,
    _ => throw ArgumentError('Unknown JobState value: $value'),
  };
}
