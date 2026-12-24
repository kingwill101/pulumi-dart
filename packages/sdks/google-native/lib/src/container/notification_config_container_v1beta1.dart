// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pub_sub_container_v1beta1.dart';

/// NotificationConfig is the configuration of notifications.
class const NotificationConfigContainerV1beta1({
  /// Notification config for Pub/Sub.
  final pulumi.Input<PubSubContainerV1beta1?>? pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          ?pulumi.Input.mapOptionalInputValue<
            PubSubContainerV1beta1,
            Map<String, dynamic>
          >(pubsub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeOptionalObjectInput(
        map['pubsub'],
        PubSubContainerV1beta1.fromMap,
      ),
    );
  }
}
