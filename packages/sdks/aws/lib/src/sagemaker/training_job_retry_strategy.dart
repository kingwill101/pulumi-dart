// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobRetryStrategy({
  /// Maximum number of retry attempts. Valid values: 1–30.
  required final pulumi.Input<int> maximumRetryAttempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maximumRetryAttempts': maximumRetryAttempts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumRetryAttempts: pulumi.decodeInput(
        map['maximumRetryAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
