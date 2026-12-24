// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The execution options of a job step.
class JobStepExecutionOptionsResponse {
  /// Initial delay between retries for job step execution.
  final pulumi.Input<int?>? initialRetryIntervalSeconds;

  /// The maximum amount of time to wait between retries for job step execution.
  final pulumi.Input<int?>? maximumRetryIntervalSeconds;

  /// Maximum number of times the job step will be reattempted if the first attempt fails.
  final pulumi.Input<int?>? retryAttempts;

  /// The backoff multiplier for the time between retries.
  final pulumi.Input<double?>? retryIntervalBackoffMultiplier;

  /// Execution timeout for the job step.
  final pulumi.Input<int?>? timeoutSeconds;

  /// Creates a new [JobStepExecutionOptionsResponse].
  /// [initialRetryIntervalSeconds] Initial delay between retries for job step execution.
  /// [maximumRetryIntervalSeconds] The maximum amount of time to wait between retries for job step execution.
  /// [retryAttempts] Maximum number of times the job step will be reattempted if the first attempt fails.
  /// [retryIntervalBackoffMultiplier] The backoff multiplier for the time between retries.
  /// [timeoutSeconds] Execution timeout for the job step.
  new({
    pulumi.Input<int?>? initialRetryIntervalSeconds,
    pulumi.Input<int?>? maximumRetryIntervalSeconds,
    pulumi.Input<int?>? retryAttempts,
    pulumi.Input<double?>? retryIntervalBackoffMultiplier,
    pulumi.Input<int?>? timeoutSeconds,
  }) : initialRetryIntervalSeconds =
           initialRetryIntervalSeconds ?? pulumi.Input.fromValue(1),
       maximumRetryIntervalSeconds =
           maximumRetryIntervalSeconds ?? pulumi.Input.fromValue(120),
       retryAttempts = retryAttempts ?? pulumi.Input.fromValue(10),
       retryIntervalBackoffMultiplier =
           retryIntervalBackoffMultiplier ?? pulumi.Input.fromValue(2),
       timeoutSeconds = timeoutSeconds ?? pulumi.Input.fromValue(43200);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialRetryIntervalSeconds': ?initialRetryIntervalSeconds,
      'maximumRetryIntervalSeconds': ?maximumRetryIntervalSeconds,
      'retryAttempts': ?retryAttempts,
      'retryIntervalBackoffMultiplier': ?retryIntervalBackoffMultiplier,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialRetryIntervalSeconds: pulumi.decodeOptionalInput(
        map['initialRetryIntervalSeconds'],
        pulumi.decodeInt,
      ),
      maximumRetryIntervalSeconds: pulumi.decodeOptionalInput(
        map['maximumRetryIntervalSeconds'],
        pulumi.decodeInt,
      ),
      retryAttempts: pulumi.decodeOptionalInput(
        map['retryAttempts'],
        pulumi.decodeInt,
      ),
      retryIntervalBackoffMultiplier: pulumi.decodeOptionalInput(
        map['retryIntervalBackoffMultiplier'],
        pulumi.decodeNumber,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
