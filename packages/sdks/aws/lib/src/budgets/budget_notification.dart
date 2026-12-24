// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetNotification({
  /// Comparison operator to use to evaluate the condition. Can be `LESS_THAN`, `EQUAL_TO` or `GREATER_THAN`.
  required final pulumi.Input<String> comparisonOperator,

  /// What kind of budget value to notify on. Can be `ACTUAL` or `FORECASTED`.
  required final pulumi.Input<String> notificationType,

  /// E-Mail addresses to notify. Either this or `subscriberSnsTopicArns` is required.
  final pulumi.Input<List<String>?>? subscriberEmailAddresses,

  /// SNS topics to notify. Either this or `subscriberEmailAddresses` is required.
  final pulumi.Input<List<String>?>? subscriberSnsTopicArns,

  /// Threshold when the notification should be sent.
  required final pulumi.Input<double> threshold,

  /// What kind of threshold is defined. Can be `PERCENTAGE` OR `ABSOLUTE_VALUE`.
  required final pulumi.Input<String> thresholdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparisonOperator': comparisonOperator,
      'notificationType': notificationType,
      'subscriberEmailAddresses': ?subscriberEmailAddresses,
      'subscriberSnsTopicArns': ?subscriberSnsTopicArns,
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
      subscriberEmailAddresses: pulumi.decodeOptionalInput(
        map['subscriberEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriberSnsTopicArns: pulumi.decodeOptionalInput(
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
