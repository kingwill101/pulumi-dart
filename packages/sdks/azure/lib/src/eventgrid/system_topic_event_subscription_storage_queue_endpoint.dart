// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionStorageQueueEndpoint({
  /// Storage queue message time to live in seconds.
  final pulumi.Input<int?>? queueMessageTimeToLiveInSeconds,

  /// Specifies the name of the storage queue where the Event Subscription will receive events.
  required final pulumi.Input<String> queueName,

  /// Specifies the id of the storage account id where the storage queue is located.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queueMessageTimeToLiveInSeconds': ?queueMessageTimeToLiveInSeconds,
      'queueName': queueName,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queueMessageTimeToLiveInSeconds: pulumi.decodeOptionalInput(
        map['queueMessageTimeToLiveInSeconds'],
        pulumi.decodeInt,
      ),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
