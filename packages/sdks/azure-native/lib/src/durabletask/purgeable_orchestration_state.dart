import 'package:pulumi/pulumi.dart' as pulumi;

/// The orchestration state to which this policy applies. If omitted, the policy applies to all purgeable orchestration states.
enum PurgeableOrchestrationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  completed("Completed"),
  failed("Failed"),
  terminated("Terminated"),
  canceled("Canceled");

  static PurgeableOrchestrationState fromValue(String value) => switch (value) {
    "Completed" => .completed,
    "Failed" => .failed,
    "Terminated" => .terminated,
    "Canceled" => .canceled,
    _ => throw ArgumentError(
      'Unknown PurgeableOrchestrationState value: $value',
    ),
  };
}
