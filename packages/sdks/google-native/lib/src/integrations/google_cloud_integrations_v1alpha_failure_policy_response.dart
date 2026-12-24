// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy that defines the task retry logic and failure type. If no FailurePolicy is defined for a task, all its dependent tasks will not be executed (i.e, a `retry_strategy` of NONE will be applied).
class const GoogleCloudIntegrationsV1alphaFailurePolicyResponse({
  /// Required if retry_strategy is FIXED_INTERVAL or LINEAR/EXPONENTIAL_BACKOFF/RESTART_INTEGRATION_WITH_BACKOFF. Defines the initial interval in seconds for backoff.
  required final pulumi.Input<String> intervalTime,

  /// Required if retry_strategy is FIXED_INTERVAL or LINEAR/EXPONENTIAL_BACKOFF/RESTART_INTEGRATION_WITH_BACKOFF. Defines the number of times the task will be retried if failed.
  required final pulumi.Input<int> maxRetries,

  /// Defines what happens to the task upon failure.
  required final pulumi.Input<String> retryStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalTime': intervalTime,
      'maxRetries': maxRetries,
      'retryStrategy': retryStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalTime: pulumi.decodeInput(
        map['intervalTime'],
        pulumi.decodeString,
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      retryStrategy: pulumi.decodeInput(
        map['retryStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
