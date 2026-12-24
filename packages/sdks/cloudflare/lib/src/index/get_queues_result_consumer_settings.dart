// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetQueuesResultConsumerSettings({
  /// The maximum number of messages to include in a batch.
  required final pulumi.Input<double> batchSize,

  /// Maximum number of concurrent consumers that may consume from this Queue. Set to `null` to automatically opt in to the platform's maximum (recommended).
  required final pulumi.Input<double> maxConcurrency,

  /// The maximum number of retries
  required final pulumi.Input<double> maxRetries,

  /// The number of milliseconds to wait for a batch to fill up before attempting to deliver it
  required final pulumi.Input<double> maxWaitTimeMs,

  /// The number of seconds to delay before making the message available for another attempt.
  required final pulumi.Input<double> retryDelay,

  /// The number of milliseconds that a message is exclusively leased. After the timeout, the message becomes available for another attempt.
  required final pulumi.Input<double> visibilityTimeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': batchSize,
      'maxConcurrency': maxConcurrency,
      'maxRetries': maxRetries,
      'maxWaitTimeMs': maxWaitTimeMs,
      'retryDelay': retryDelay,
      'visibilityTimeoutMs': visibilityTimeoutMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeInput(map['batchSize'], pulumi.decodeNumber),
      maxConcurrency: pulumi.decodeInput(
        map['maxConcurrency'],
        pulumi.decodeNumber,
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeNumber),
      maxWaitTimeMs: pulumi.decodeInput(
        map['maxWaitTimeMs'],
        pulumi.decodeNumber,
      ),
      retryDelay: pulumi.decodeInput(map['retryDelay'], pulumi.decodeNumber),
      visibilityTimeoutMs: pulumi.decodeInput(
        map['visibilityTimeoutMs'],
        pulumi.decodeNumber,
      ),
    );
  }
}
