import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the current operational state of the deployment (and, intrinsically, of the comprising agents).
enum AgentDeploymentState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  starting("Starting"),
  running("Running"),
  stopping("Stopping"),
  stopped("Stopped"),
  failed("Failed"),
  deleting("Deleting"),
  deleted("Deleted"),
  updating("Updating");

  static AgentDeploymentState fromValue(String value) => switch (value) {
    "Starting" => .starting,
    "Running" => .running,
    "Stopping" => .stopping,
    "Stopped" => .stopped,
    "Failed" => .failed,
    "Deleting" => .deleting,
    "Deleted" => .deleted,
    "Updating" => .updating,
    _ => throw ArgumentError('Unknown AgentDeploymentState value: $value'),
  };
}
