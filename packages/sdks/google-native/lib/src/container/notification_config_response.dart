// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pub_sub_response.dart';

/// NotificationConfig is the configuration of notifications.
class const NotificationConfigResponse({
  /// Notification config for Pub/Sub.
  required final pulumi.Input<PubSubResponse> pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          pulumi.Input.mapInputValue<PubSubResponse, Map<String, dynamic>>(
            pubsub,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeObjectInput(map['pubsub'], PubSubResponse.fromMap),
    );
  }
}
