import 'package:pulumi/pulumi.dart' as pulumi;

/// If omitted, the default value is Requeue.
enum ComputeNodeDeallocationOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  requeue("Requeue"),
  terminate("Terminate"),
  taskCompletion("TaskCompletion"),
  retainedData("RetainedData");

  static ComputeNodeDeallocationOption fromValue(String value) =>
      switch (value) {
        "Requeue" => .requeue,
        "Terminate" => .terminate,
        "TaskCompletion" => .taskCompletion,
        "RetainedData" => .retainedData,
        _ => throw ArgumentError(
          'Unknown ComputeNodeDeallocationOption value: $value',
        ),
      };
}
