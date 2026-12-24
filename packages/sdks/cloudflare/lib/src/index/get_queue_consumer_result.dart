// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queue_consumer_settings.dart';

/// Result data returned by getQueueConsumer.
class const GetQueueConsumerResult({
  /// A Resource identifier.
  final String? accountId,

  /// A Resource identifier.
  final String? consumerId,
  final String? createdOn,

  /// Name of the dead letter queue, or empty string if not configured
  final String? deadLetterQueue,

  /// A Resource identifier.
  final String? id,

  /// A Resource identifier.
  final String? queueId,
  final String? queueName,

  /// For `type: worker`: Name of a Worker
  final String? scriptName,
  final GetQueueConsumerSettings? settings,

  /// Available values: "worker", "httpPull".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'consumerId': ?consumerId,
      'createdOn': ?createdOn,
      'deadLetterQueue': ?deadLetterQueue,
      'id': ?id,
      'queueId': ?queueId,
      'queueName': ?queueName,
      'scriptName': ?scriptName,
      'settings': ?settings?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      consumerId: pulumi.decodeOptional(map['consumerId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      deadLetterQueue: pulumi.decodeOptional(
        map['deadLetterQueue'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      queueId: pulumi.decodeOptional(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptional(map['queueName'], pulumi.decodeString),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
      settings: pulumi.decodeNullableObject(
        map['settings'],
        GetQueueConsumerSettings.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
