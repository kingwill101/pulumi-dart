// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A custom alert rule that checks if the number of activities (depends on the custom alert type) in a time window is within the given range.
class const TimeWindowCustomAlertRuleResponse({
  /// The description of the custom alert.
  required final pulumi.Input<String> description,

  /// The display name of the custom alert.
  required final pulumi.Input<String> displayName,

  /// Status of the custom alert.
  required final pulumi.Input<bool> isEnabled,

  /// The maximum threshold.
  required final pulumi.Input<int> maxThreshold,

  /// The minimum threshold.
  required final pulumi.Input<int> minThreshold,

  /// The type of the custom alert rule.
  /// Expected value is 'TimeWindowCustomAlertRule'.
  required final pulumi.Input<String> ruleType,

  /// The time window size in iso8601 format.
  required final pulumi.Input<String> timeWindowSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'isEnabled': isEnabled,
      'maxThreshold': maxThreshold,
      'minThreshold': minThreshold,
      'ruleType': ruleType,
      'timeWindowSize': timeWindowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      maxThreshold: pulumi.decodeInput(map['maxThreshold'], pulumi.decodeInt),
      minThreshold: pulumi.decodeInput(map['minThreshold'], pulumi.decodeInt),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      timeWindowSize: pulumi.decodeInput(
        map['timeWindowSize'],
        pulumi.decodeString,
      ),
    );
  }
}
