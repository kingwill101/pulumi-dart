// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Retry settings for a batch inference operation.
class BatchRetrySettingsResponse {
  /// Maximum retry count for a mini-batch
  final pulumi.Input<int?>? maxRetries;

  /// Invocation timeout for a mini-batch, in ISO 8601 format.
  final pulumi.Input<String?>? timeout;

  /// Creates a new [BatchRetrySettingsResponse].
  /// [maxRetries] Maximum retry count for a mini-batch
  /// [timeout] Invocation timeout for a mini-batch, in ISO 8601 format.
  new({pulumi.Input<int?>? maxRetries, pulumi.Input<String?>? timeout})
    : maxRetries = maxRetries ?? pulumi.Input.fromValue(3),
      timeout = timeout ?? pulumi.Input.fromValue('PT30S');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRetries': ?maxRetries, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
