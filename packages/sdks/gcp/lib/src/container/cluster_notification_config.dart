// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_notification_config_pubsub.dart';

class const ClusterNotificationConfig({
  /// The pubsub config for the cluster's upgrade notifications.
  required final pulumi.Input<ClusterNotificationConfigPubsub> pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          pulumi.Input.mapInputValue<
            ClusterNotificationConfigPubsub,
            Map<String, dynamic>
          >(pubsub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeObjectInput(
        map['pubsub'],
        ClusterNotificationConfigPubsub.fromMap,
      ),
    );
  }
}
