import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum NotebookInstanceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deleting("Deleting"),
  failed("Failed"),
  inService("InService"),
  pending("Pending"),
  stopped("Stopped"),
  stopping("Stopping"),
  updating("Updating");

  static NotebookInstanceStatus fromValue(String value) => switch (value) {
    "Deleting" => .deleting,
    "Failed" => .failed,
    "InService" => .inService,
    "Pending" => .pending,
    "Stopped" => .stopped,
    "Stopping" => .stopping,
    "Updating" => .updating,
    _ => throw ArgumentError('Unknown NotebookInstanceStatus value: $value'),
  };
}
