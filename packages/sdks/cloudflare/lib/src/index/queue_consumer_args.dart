// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_consumer_settings.dart';

/// {@template pulumi_index_queue_consumer_queue_consumer_args_doc}
/// The set of arguments for QueueConsumer.
/// {@endtemplate}
/// {@macro pulumi_index_queue_consumer_queue_consumer_args_doc}
class const QueueConsumerArgs({
  /// A Resource identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? deadLetterQueue,

  /// A Resource identifier.
  required final pulumi.Input<String> queueId,

  /// For `type: worker`: Name of a Worker
  final pulumi.Input<String?>? scriptName,
  final pulumi.Input<QueueConsumerSettings?>? settings,

  /// Available values: "worker", "httpPull", "notification".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'deadLetterQueue': ?deadLetterQueue,
      'queueId': queueId,
      'scriptName': ?scriptName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueConsumerSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      deadLetterQueue: pulumi.decodeOptionalInput(
        map['deadLetterQueue'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        QueueConsumerSettings.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
