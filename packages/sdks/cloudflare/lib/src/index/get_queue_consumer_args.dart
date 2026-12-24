// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_queue_consumer_get_queue_consumer_args_doc}
/// Arguments for getQueueConsumer.
/// {@endtemplate}
/// {@macro pulumi_index_get_queue_consumer_get_queue_consumer_args_doc}
class const GetQueueConsumerArgs({
  /// A Resource identifier.
  required final pulumi.Input<String> accountId,

  /// A Resource identifier.
  required final pulumi.Input<String> consumerId,

  /// A Resource identifier.
  required final pulumi.Input<String> queueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'consumerId': consumerId,
      'queueId': queueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      consumerId: pulumi.decodeInput(map['consumerId'], pulumi.decodeString),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
    );
  }
}
