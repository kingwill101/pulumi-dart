// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleRepairRolloutRuleRepairPhaseRetry({
  /// Required. Total number of retries. Retry is skipped if set to 0; The minimum value is 1, and the maximum value is 10.
  required final pulumi.Input<String> attempts,

  /// Optional. The pattern of how wait time will be increased. Default is linear. Backoff mode will be ignored if wait is 0.
  /// Possible values are: `BACKOFF_MODE_UNSPECIFIED`, `BACKOFF_MODE_LINEAR`, `BACKOFF_MODE_EXPONENTIAL`.
  final pulumi.Input<String?>? backoffMode,

  /// Optional. How long to wait for the first retry. Default is 0, and the maximum value is 14d. A duration in seconds with up to nine fractional digits, ending with 's'. Example: `3.5s`.
  final pulumi.Input<String?>? wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attempts': attempts,
      'backoffMode': ?backoffMode,
      'wait': ?wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attempts: pulumi.decodeInput(map['attempts'], pulumi.decodeString),
      backoffMode: pulumi.decodeOptionalInput(
        map['backoffMode'],
        pulumi.decodeString,
      ),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeString),
    );
  }
}
