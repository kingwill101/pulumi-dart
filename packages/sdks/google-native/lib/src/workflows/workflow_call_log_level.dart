import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Describes the level of platform logging to apply to calls and call responses during executions of this workflow. If both the workflow and the execution specify a logging level, the execution level takes precedence.
enum WorkflowCallLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  callLogLevelUnspecified("CALL_LOG_LEVEL_UNSPECIFIED"),
  logAllCalls("LOG_ALL_CALLS"),
  logErrorsOnly("LOG_ERRORS_ONLY"),
  logNone("LOG_NONE");

  static WorkflowCallLogLevel fromValue(String value) => switch (value) {
    "CALL_LOG_LEVEL_UNSPECIFIED" => .callLogLevelUnspecified,
    "LOG_ALL_CALLS" => .logAllCalls,
    "LOG_ERRORS_ONLY" => .logErrorsOnly,
    "LOG_NONE" => .logNone,
    _ => throw ArgumentError('Unknown WorkflowCallLogLevel value: $value'),
  };
}
