// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the storage queue destination for an event subscription.
class const StorageQueueEventSubscriptionDestinationResponse({
  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'StorageQueue'.
  required final pulumi.Input<String> endpointType,

  /// Storage queue message time to live in seconds. This value cannot be zero or negative with the exception of using -1 to indicate that the Time To Live of the message is Infinite.
  final pulumi.Input<double?>? queueMessageTimeToLiveInSeconds,

  /// The name of the Storage queue under a storage account that is the destination of an event subscription.
  final pulumi.Input<String?>? queueName,

  /// The Azure Resource ID of the storage account that contains the queue that is the destination of an event subscription.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointType': endpointType,
      'queueMessageTimeToLiveInSeconds': ?queueMessageTimeToLiveInSeconds,
      'queueName': ?queueName,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      queueMessageTimeToLiveInSeconds: pulumi.decodeOptionalInput(
        map['queueMessageTimeToLiveInSeconds'],
        pulumi.decodeNumber,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
