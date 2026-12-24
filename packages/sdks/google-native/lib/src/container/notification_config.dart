// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pub_sub.dart';

/// NotificationConfig is the configuration of notifications.
class const NotificationConfig({
  /// Notification config for Pub/Sub.
  final pulumi.Input<PubSub?>? pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          ?pulumi.Input.mapOptionalInputValue<PubSub, Map<String, dynamic>>(
            pubsub,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeOptionalObjectInput(map['pubsub'], PubSub.fromMap),
    );
  }
}
