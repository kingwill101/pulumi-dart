// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'push_info.dart';
import 'queue_info.dart';

/// Properties of the delivery configuration information of the event subscription.
class const DeliveryConfiguration({
  /// Delivery mode of the event subscription.
  final pulumi.Input<dynamic>? deliveryMode,

  /// This property should be populated when deliveryMode is push and represents information about the push subscription.
  final pulumi.Input<PushInfo?>? push,

  /// This property should be populated when deliveryMode is queue and represents information about the queue subscription.
  final pulumi.Input<QueueInfo?>? queue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryMode': ?deliveryMode,
      'push':
          ?pulumi.Input.mapOptionalInputValue<PushInfo, Map<String, dynamic>>(
            push,
            (value) => value.toMap(),
          ),
      'queue':
          ?pulumi.Input.mapOptionalInputValue<QueueInfo, Map<String, dynamic>>(
            queue,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryMode: pulumi.decodeOptionalInput(
        map['deliveryMode'],
        (value) => value,
      ),
      push: pulumi.decodeOptionalObjectInput(map['push'], PushInfo.fromMap),
      queue: pulumi.decodeOptionalObjectInput(map['queue'], QueueInfo.fromMap),
    );
  }
}
