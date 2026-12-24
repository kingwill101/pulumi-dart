// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetActionActionThreshold({
  /// Type of threshold for a notification. Valid values are `PERCENTAGE` or `ABSOLUTE_VALUE`.
  required final pulumi.Input<String> actionThresholdType,

  /// Threshold of a notification.
  required final pulumi.Input<double> actionThresholdValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionThresholdType': actionThresholdType,
      'actionThresholdValue': actionThresholdValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionThresholdType: pulumi.decodeInput(
        map['actionThresholdType'],
        pulumi.decodeString,
      ),
      actionThresholdValue: pulumi.decodeInput(
        map['actionThresholdValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}
