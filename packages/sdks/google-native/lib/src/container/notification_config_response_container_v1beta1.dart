// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pub_sub_response_container_v1beta1.dart';

/// NotificationConfig is the configuration of notifications.
class const NotificationConfigResponseContainerV1beta1({
  /// Notification config for Pub/Sub.
  required final pulumi.Input<PubSubResponseContainerV1beta1> pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          pulumi.Input.mapInputValue<
            PubSubResponseContainerV1beta1,
            Map<String, dynamic>
          >(pubsub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeObjectInput(
        map['pubsub'],
        PubSubResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
