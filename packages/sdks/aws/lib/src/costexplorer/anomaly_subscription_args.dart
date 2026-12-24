// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_subscription_subscriber.dart';
import 'anomaly_subscription_threshold_expression.dart';

/// {@template pulumi_costexplorer_anomaly_subscription_anomaly_subscription_args_doc}
/// The set of arguments for AnomalySubscription.
/// {@endtemplate}
/// {@macro pulumi_costexplorer_anomaly_subscription_anomaly_subscription_args_doc}
class const AnomalySubscriptionArgs({
  /// The unique identifier for the AWS account in which the anomaly subscription ought to be created.
  final pulumi.Input<String?>? accountId,

  /// The frequency that anomaly reports are sent. Valid Values: `DAILY` | `IMMEDIATE` | `WEEKLY`.
  required final pulumi.Input<String> frequency,

  /// A list of cost anomaly monitors.
  required final pulumi.Input<List<String>> monitorArnLists,

  /// The name for the subscription.
  final pulumi.Input<String?>? name,

  /// A subscriber configuration. Multiple subscribers can be defined.
  required final pulumi.Input<List<AnomalySubscriptionSubscriber>> subscribers,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// An Expression object used to specify the anomalies that you want to generate alerts for. See Threshold Expression.
  final pulumi.Input<AnomalySubscriptionThresholdExpression?>?
  thresholdExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'frequency': frequency,
      'monitorArnLists': monitorArnLists,
      'name': ?name,
      'subscribers':
          pulumi.Input.mapInputValue<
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
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      monitorArnLists: pulumi.decodeInput(
        map['monitorArnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subscribers: pulumi.decodeInput(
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
      thresholdExpression: pulumi.decodeOptionalObjectInput(
        map['thresholdExpression'],
        AnomalySubscriptionThresholdExpression.fromMap,
      ),
    );
  }
}
