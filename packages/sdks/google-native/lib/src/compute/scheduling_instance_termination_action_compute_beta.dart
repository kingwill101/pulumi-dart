import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the termination action for the instance.
enum SchedulingInstanceTerminationActionComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  delete("DELETE"),
  instanceTerminationActionUnspecified(
    "INSTANCE_TERMINATION_ACTION_UNSPECIFIED",
  ),
  stop("STOP");

  static SchedulingInstanceTerminationActionComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "DELETE" => .delete,
    "INSTANCE_TERMINATION_ACTION_UNSPECIFIED" =>
      .instanceTerminationActionUnspecified,
    "STOP" => .stop,
    _ => throw ArgumentError(
      'Unknown SchedulingInstanceTerminationActionComputeBeta value: $value',
    ),
  };
}
