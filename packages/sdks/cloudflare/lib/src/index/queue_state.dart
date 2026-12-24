// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_consumer.dart';
import 'queue_producer.dart';
import 'queue_settings.dart';

/// Input properties used for looking up and filtering Queue resources.
class const QueueState({
  /// A Resource identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<List<QueueConsumer>?>? consumers,
  final pulumi.Input<double?>? consumersTotalCount,
  final pulumi.Input<String?>? createdOn,

  /// Available values: "eu", "us", "fedramp".
  final pulumi.Input<String?>? jurisdiction,
  final pulumi.Input<String?>? modifiedOn,
  final pulumi.Input<List<QueueProducer>?>? producers,
  final pulumi.Input<double?>? producersTotalCount,
  final pulumi.Input<String?>? queueId,
  final pulumi.Input<String?>? queueName,

  /// Optional delivery and message retention settings for the new queue.
  final pulumi.Input<QueueSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'consumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueueConsumer>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<QueueConsumer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'consumersTotalCount': ?consumersTotalCount,
      'createdOn': ?createdOn,
      'jurisdiction': ?jurisdiction,
      'modifiedOn': ?modifiedOn,
      'producers':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueueProducer>,
            List<Map<String, dynamic>>
          >(
            producers,
            (value) =>
                pulumi.Input.encodeList<QueueProducer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'producersTotalCount': ?producersTotalCount,
      'queueId': ?queueId,
      'queueName': ?queueName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      consumers: pulumi.decodeOptionalInput(
        map['consumers'],
        (value) => pulumi.decodeObjectList(value, QueueConsumer.fromMap),
      ),
      consumersTotalCount: pulumi.decodeOptionalInput(
        map['consumersTotalCount'],
        pulumi.decodeNumber,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      producers: pulumi.decodeOptionalInput(
        map['producers'],
        (value) => pulumi.decodeObjectList(value, QueueProducer.fromMap),
      ),
      producersTotalCount: pulumi.decodeOptionalInput(
        map['producersTotalCount'],
        pulumi.decodeNumber,
      ),
      queueId: pulumi.decodeOptionalInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        QueueSettings.fromMap,
      ),
    );
  }
}
