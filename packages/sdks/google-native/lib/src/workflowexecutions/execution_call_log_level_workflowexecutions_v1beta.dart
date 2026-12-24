import 'package:pulumi/pulumi.dart' as pulumi;

/// The call logging level associated to this execution.
enum ExecutionCallLogLevelWorkflowexecutionsV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  callLogLevelUnspecified("CALL_LOG_LEVEL_UNSPECIFIED"),
  logAllCalls("LOG_ALL_CALLS"),
  logErrorsOnly("LOG_ERRORS_ONLY");

  static ExecutionCallLogLevelWorkflowexecutionsV1beta fromValue(
    String value,
  ) => switch (value) {
    "CALL_LOG_LEVEL_UNSPECIFIED" => .callLogLevelUnspecified,
    "LOG_ALL_CALLS" => .logAllCalls,
    "LOG_ERRORS_ONLY" => .logErrorsOnly,
    _ => throw ArgumentError(
      'Unknown ExecutionCallLogLevelWorkflowexecutionsV1beta value: $value',
    ),
  };
}
