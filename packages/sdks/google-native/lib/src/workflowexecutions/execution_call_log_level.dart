import 'package:pulumi/pulumi.dart' as pulumi;

/// The call logging level associated to this execution.
enum ExecutionCallLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  callLogLevelUnspecified("CALL_LOG_LEVEL_UNSPECIFIED"),
  logAllCalls("LOG_ALL_CALLS"),
  logErrorsOnly("LOG_ERRORS_ONLY"),
  logNone("LOG_NONE");

  static ExecutionCallLogLevel fromValue(String value) => switch (value) {
    "CALL_LOG_LEVEL_UNSPECIFIED" => .callLogLevelUnspecified,
    "LOG_ALL_CALLS" => .logAllCalls,
    "LOG_ERRORS_ONLY" => .logErrorsOnly,
    "LOG_NONE" => .logNone,
    _ => throw ArgumentError('Unknown ExecutionCallLogLevel value: $value'),
  };
}
