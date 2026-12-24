// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_consumer_settings.dart';

class const QueueConsumer({
  /// A Resource identifier.
  final pulumi.Input<String?>? consumerId,
  final pulumi.Input<String?>? createdOn,

  /// Name of the dead letter queue, or empty string if not configured
  final pulumi.Input<String?>? deadLetterQueue,
  final pulumi.Input<String?>? queueName,

  /// For `type: worker`: Name of a Worker
  final pulumi.Input<String?>? scriptName,
  final pulumi.Input<QueueConsumerSettings?>? settings,

  /// Available values: "worker", "httpPull".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerId': ?consumerId,
      'createdOn': ?createdOn,
      'deadLetterQueue': ?deadLetterQueue,
      'queueName': ?queueName,
      'scriptName': ?scriptName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueConsumerSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerId: pulumi.decodeOptionalInput(
        map['consumerId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      deadLetterQueue: pulumi.decodeOptionalInput(
        map['deadLetterQueue'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        QueueConsumerSettings.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
