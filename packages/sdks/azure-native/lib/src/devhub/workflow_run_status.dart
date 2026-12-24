import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the status of the workflow run
enum WorkflowRunStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueQueued("queued"),
  valueInprogress("inprogress"),
  valueCompleted("completed");

  static WorkflowRunStatus fromValue(String value) => switch (value) {
    "queued" => .valueQueued,
    "inprogress" => .valueInprogress,
    "completed" => .valueCompleted,
    _ => throw ArgumentError('Unknown WorkflowRunStatus value: $value'),
  };
}
