import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the termination action for the instance.
enum SchedulingInstanceTerminationActionComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  delete("DELETE"),
  instanceTerminationActionUnspecified(
    "INSTANCE_TERMINATION_ACTION_UNSPECIFIED",
  ),
  stop("STOP");

  static SchedulingInstanceTerminationActionComputeV1 fromValue(String value) =>
      switch (value) {
        "DELETE" => .delete,
        "INSTANCE_TERMINATION_ACTION_UNSPECIFIED" =>
          .instanceTerminationActionUnspecified,
        "STOP" => .stop,
        _ => throw ArgumentError(
          'Unknown SchedulingInstanceTerminationActionComputeV1 value: $value',
        ),
      };
}
