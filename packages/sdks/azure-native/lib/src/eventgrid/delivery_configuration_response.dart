// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'push_info_response.dart';
import 'queue_info_response.dart';

/// Properties of the delivery configuration information of the event subscription.
class const DeliveryConfigurationResponse({
  /// Delivery mode of the event subscription.
  final pulumi.Input<String?>? deliveryMode,

  /// This property should be populated when deliveryMode is push and represents information about the push subscription.
  final pulumi.Input<PushInfoResponse?>? push,

  /// This property should be populated when deliveryMode is queue and represents information about the queue subscription.
  final pulumi.Input<QueueInfoResponse?>? queue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryMode': ?deliveryMode,
      'push':
          ?pulumi.Input.mapOptionalInputValue<
            PushInfoResponse,
            Map<String, dynamic>
          >(push, (value) => value.toMap()),
      'queue':
          ?pulumi.Input.mapOptionalInputValue<
            QueueInfoResponse,
            Map<String, dynamic>
          >(queue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryMode: pulumi.decodeOptionalInput(
        map['deliveryMode'],
        pulumi.decodeString,
      ),
      push: pulumi.decodeOptionalObjectInput(
        map['push'],
        PushInfoResponse.fromMap,
      ),
      queue: pulumi.decodeOptionalObjectInput(
        map['queue'],
        QueueInfoResponse.fromMap,
      ),
    );
  }
}
