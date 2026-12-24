// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBudgetNotification({
  /// Comparison operator used to evaluate the condition. Valid values: `LESS_THAN`, `EQUAL_TO`, `GREATER_THAN`.
  required final pulumi.Input<String> comparisonOperator,

  /// Type of budget value to notify on. Valid values: `ACTUAL`, `FORECASTED`.
  required final pulumi.Input<String> notificationType,

  /// Email addresses to notify.
  required final pulumi.Input<List<String>> subscriberEmailAddresses,

  /// SNS topics to notify.
  required final pulumi.Input<List<String>> subscriberSnsTopicArns,

  /// Threshold at which the notification is sent.
  required final pulumi.Input<double> threshold,

  /// Type of threshold. Valid values: `PERCENTAGE`, `ABSOLUTE_VALUE`.
  required final pulumi.Input<String> thresholdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparisonOperator': comparisonOperator,
      'notificationType': notificationType,
      'subscriberEmailAddresses': subscriberEmailAddresses,
      'subscriberSnsTopicArns': subscriberSnsTopicArns,
      'threshold': threshold,
      'thresholdType': thresholdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparisonOperator: pulumi.decodeInput(
        map['comparisonOperator'],
        pulumi.decodeString,
      ),
      notificationType: pulumi.decodeInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      subscriberEmailAddresses: pulumi.decodeInput(
        map['subscriberEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriberSnsTopicArns: pulumi.decodeInput(
        map['subscriberSnsTopicArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      thresholdType: pulumi.decodeInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
    );
  }
}
