// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_subscription_subscriber.dart';
import 'anomaly_subscription_threshold_expression.dart';

/// Input properties used for looking up and filtering AnomalySubscription resources.
class const AnomalySubscriptionState({
  /// The unique identifier for the AWS account in which the anomaly subscription ought to be created.
  final pulumi.Input<String?>? accountId,

  /// ARN of the anomaly subscription.
  final pulumi.Input<String?>? arn,

  /// The frequency that anomaly reports are sent. Valid Values: `DAILY` | `IMMEDIATE` | `WEEKLY`.
  final pulumi.Input<String?>? frequency,

  /// A list of cost anomaly monitors.
  final pulumi.Input<List<String>?>? monitorArnLists,

  /// The name for the subscription.
  final pulumi.Input<String?>? name,

  /// A subscriber configuration. Multiple subscribers can be defined.
  final pulumi.Input<List<AnomalySubscriptionSubscriber>?>? subscribers,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// An Expression object used to specify the anomalies that you want to generate alerts for. See Threshold Expression.
  final pulumi.Input<AnomalySubscriptionThresholdExpression?>?
  thresholdExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'frequency': ?frequency,
      'monitorArnLists': ?monitorArnLists,
      'name': ?name,
      'subscribers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnomalySubscriptionSubscriber>,
            List<Map<String, dynamic>>
          >(
            subscribers,
            (value) =>
                pulumi.Input.encodeList<
                  AnomalySubscriptionSubscriber,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'thresholdExpression':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpression,
            Map<String, dynamic>
          >(thresholdExpression, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      monitorArnLists: pulumi.decodeOptionalInput(
        map['monitorArnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subscribers: pulumi.decodeOptionalInput(
        map['subscribers'],
        (value) => pulumi.decodeObjectList(
          value,
          AnomalySubscriptionSubscriber.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thresholdExpression: pulumi.decodeOptionalObjectInput(
        map['thresholdExpression'],
        AnomalySubscriptionThresholdExpression.fromMap,
      ),
    );
  }
}
