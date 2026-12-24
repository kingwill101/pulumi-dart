// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queues_result_consumer_settings.dart';

class const GetQueuesResultConsumer({
  /// A Resource identifier.
  required final pulumi.Input<String> consumerId,
  required final pulumi.Input<String> createdOn,

  /// Name of the dead letter queue, or empty string if not configured
  required final pulumi.Input<String> deadLetterQueue,
  required final pulumi.Input<String> queueName,

  /// For `type: worker`: Name of a Worker
  required final pulumi.Input<String> scriptName,
  required final pulumi.Input<GetQueuesResultConsumerSettings> settings,

  /// Available values: "worker", "httpPull".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerId': consumerId,
      'createdOn': createdOn,
      'deadLetterQueue': deadLetterQueue,
      'queueName': queueName,
      'scriptName': scriptName,
      'settings':
          pulumi.Input.mapInputValue<
            GetQueuesResultConsumerSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerId: pulumi.decodeInput(map['consumerId'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      deadLetterQueue: pulumi.decodeInput(
        map['deadLetterQueue'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        GetQueuesResultConsumerSettings.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
