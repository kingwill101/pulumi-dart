import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheduling policy for Tasks in the TaskGroup. The default value is AS_SOON_AS_POSSIBLE.
enum TaskGroupSchedulingPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schedulingPolicyUnspecified("SCHEDULING_POLICY_UNSPECIFIED"),
  asSoonAsPossible("AS_SOON_AS_POSSIBLE"),
  inOrder("IN_ORDER");

  static TaskGroupSchedulingPolicy fromValue(String value) => switch (value) {
    "SCHEDULING_POLICY_UNSPECIFIED" => .schedulingPolicyUnspecified,
    "AS_SOON_AS_POSSIBLE" => .asSoonAsPossible,
    "IN_ORDER" => .inOrder,
    _ => throw ArgumentError('Unknown TaskGroupSchedulingPolicy value: $value'),
  };
}
