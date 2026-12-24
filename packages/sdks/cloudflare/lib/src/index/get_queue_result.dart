// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queue_consumer.dart';
import 'get_queue_producer.dart';
import 'get_queue_settings.dart';

/// Result data returned by getQueue.
class const GetQueueResult({
  /// A Resource identifier.
  final String? accountId,
  final List<GetQueueConsumer>? consumers,
  final double? consumersTotalCount,
  final String? createdOn,

  /// A Resource identifier.
  final String? id,

  /// Available values: "eu", "us", "fedramp".
  final String? jurisdiction,
  final String? modifiedOn,
  final List<GetQueueProducer>? producers,
  final double? producersTotalCount,

  /// A Resource identifier.
  final String? queueId,
  final String? queueName,
  final GetQueueSettings? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'consumers': ?switch (consumers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetQueueConsumer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'consumersTotalCount': ?consumersTotalCount,
      'createdOn': ?createdOn,
      'id': ?id,
      'jurisdiction': ?jurisdiction,
      'modifiedOn': ?modifiedOn,
      'producers': ?switch (producers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetQueueProducer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'producersTotalCount': ?producersTotalCount,
      'queueId': ?queueId,
      'queueName': ?queueName,
      'settings': ?settings?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      consumers: pulumi.decodeOptional(
        map['consumers'],
        (value) => pulumi.decodeObjectList(value, GetQueueConsumer.fromMap),
      ),
      consumersTotalCount: pulumi.decodeOptional(
        map['consumersTotalCount'],
        pulumi.decodeNumber,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptional(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      producers: pulumi.decodeOptional(
        map['producers'],
        (value) => pulumi.decodeObjectList(value, GetQueueProducer.fromMap),
      ),
      producersTotalCount: pulumi.decodeOptional(
        map['producersTotalCount'],
        pulumi.decodeNumber,
      ),
      queueId: pulumi.decodeOptional(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptional(map['queueName'], pulumi.decodeString),
      settings: pulumi.decodeNullableObject(
        map['settings'],
        GetQueueSettings.fromMap,
      ),
    );
  }
}
