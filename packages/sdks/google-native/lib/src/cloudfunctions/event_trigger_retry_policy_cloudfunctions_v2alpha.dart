import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. If unset, then defaults to ignoring failures (i.e. not retrying them).
enum EventTriggerRetryPolicyCloudfunctionsV2alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  retryPolicyUnspecified("RETRY_POLICY_UNSPECIFIED"),
  retryPolicyDoNotRetry("RETRY_POLICY_DO_NOT_RETRY"),
  retryPolicyRetry("RETRY_POLICY_RETRY");

  static EventTriggerRetryPolicyCloudfunctionsV2alpha fromValue(String value) =>
      switch (value) {
        "RETRY_POLICY_UNSPECIFIED" => .retryPolicyUnspecified,
        "RETRY_POLICY_DO_NOT_RETRY" => .retryPolicyDoNotRetry,
        "RETRY_POLICY_RETRY" => .retryPolicyRetry,
        _ => throw ArgumentError(
          'Unknown EventTriggerRetryPolicyCloudfunctionsV2alpha value: $value',
        ),
      };
}
