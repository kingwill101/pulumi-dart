// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CanaryScheduleRetryConfig({
  /// Maximum number of retries. The value must be less than or equal to `2`. If `maxRetries` is `2`, `run_config.timeout_in_seconds` should be less than 600 seconds. Defaults to `0`.
  required final pulumi.Input<int> maxRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRetries': maxRetries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
    );
  }
}
