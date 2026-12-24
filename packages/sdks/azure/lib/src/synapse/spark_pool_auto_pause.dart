// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SparkPoolAutoPause({
  /// Number of minutes of idle time before the Spark Pool is automatically paused. Must be between `5` and `10080`.
  required final pulumi.Input<int> delayInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'delayInMinutes': delayInMinutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delayInMinutes: pulumi.decodeInput(
        map['delayInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
