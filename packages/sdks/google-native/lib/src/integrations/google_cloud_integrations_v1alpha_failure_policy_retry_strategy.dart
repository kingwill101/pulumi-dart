import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines what happens to the task upon failure.
enum GoogleCloudIntegrationsV1alphaFailurePolicyRetryStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  retryStrategyUnspecified("RETRY_STRATEGY_UNSPECIFIED"),
  ignore("IGNORE"),
  none("NONE"),
  fatal("FATAL"),
  fixedInterval("FIXED_INTERVAL"),
  linearBackoff("LINEAR_BACKOFF"),
  exponentialBackoff("EXPONENTIAL_BACKOFF"),
  restartIntegrationWithBackoff("RESTART_INTEGRATION_WITH_BACKOFF");

  static GoogleCloudIntegrationsV1alphaFailurePolicyRetryStrategy fromValue(
    String value,
  ) => switch (value) {
    "RETRY_STRATEGY_UNSPECIFIED" => .retryStrategyUnspecified,
    "IGNORE" => .ignore,
    "NONE" => .none,
    "FATAL" => .fatal,
    "FIXED_INTERVAL" => .fixedInterval,
    "LINEAR_BACKOFF" => .linearBackoff,
    "EXPONENTIAL_BACKOFF" => .exponentialBackoff,
    "RESTART_INTEGRATION_WITH_BACKOFF" => .restartIntegrationWithBackoff,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaFailurePolicyRetryStrategy value: $value',
    ),
  };
}
