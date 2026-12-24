import 'package:pulumi/pulumi.dart' as pulumi;

/// The state.
enum WorkflowState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueCompleted("Completed"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueDeleted("Deleted"),
  valueSuspended("Suspended");

  static WorkflowState fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Completed" => .valueCompleted,
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "Deleted" => .valueDeleted,
    "Suspended" => .valueSuspended,
    _ => throw ArgumentError('Unknown WorkflowState value: $value'),
  };
}
