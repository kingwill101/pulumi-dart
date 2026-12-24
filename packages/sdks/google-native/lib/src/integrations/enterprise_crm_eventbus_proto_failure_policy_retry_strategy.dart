import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines what happens to the task upon failure.
enum EnterpriseCrmEventbusProtoFailurePolicyRetryStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  ignore("IGNORE"),
  none("NONE"),
  fatal("FATAL"),
  fixedInterval("FIXED_INTERVAL"),
  linearBackoff("LINEAR_BACKOFF"),
  exponentialBackoff("EXPONENTIAL_BACKOFF"),
  restartWorkflowWithBackoff("RESTART_WORKFLOW_WITH_BACKOFF");

  static EnterpriseCrmEventbusProtoFailurePolicyRetryStrategy fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "IGNORE" => .ignore,
    "NONE" => .none,
    "FATAL" => .fatal,
    "FIXED_INTERVAL" => .fixedInterval,
    "LINEAR_BACKOFF" => .linearBackoff,
    "EXPONENTIAL_BACKOFF" => .exponentialBackoff,
    "RESTART_WORKFLOW_WITH_BACKOFF" => .restartWorkflowWithBackoff,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoFailurePolicyRetryStrategy value: $value',
    ),
  };
}
