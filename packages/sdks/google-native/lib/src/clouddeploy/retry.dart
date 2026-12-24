// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_backoff_mode.dart';

/// Retries the failed job.
class const Retry({
  /// Total number of retries. Retry will skipped if set to 0; The minimum value is 1, and the maximum value is 10.
  required final pulumi.Input<String> attempts,

  /// Optional. The pattern of how wait time will be increased. Default is linear. Backoff mode will be ignored if `wait` is 0.
  final pulumi.Input<RetryBackoffMode?>? backoffMode,

  /// Optional. How long to wait for the first retry. Default is 0, and the maximum value is 14d.
  final pulumi.Input<String?>? wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attempts': attempts,
      'backoffMode':
          ?pulumi.Input.mapOptionalInputValue<RetryBackoffMode, String>(
            backoffMode,
            (value) => value.wireValue,
          ),
      'wait': ?wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attempts: pulumi.decodeInput(map['attempts'], pulumi.decodeString),
      backoffMode: pulumi.decodeEnumOptionalInput(
        map['backoffMode'],
        RetryBackoffMode.fromValue,
      ),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeString),
    );
  }
}
