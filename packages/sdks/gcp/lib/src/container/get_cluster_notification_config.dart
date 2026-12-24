// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_notification_config_pubsub.dart';

class const GetClusterNotificationConfig({
  /// Notification config for Cloud Pub/Sub
  required final pulumi.Input<List<GetClusterNotificationConfigPubsub>> pubsubs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsubs':
          pulumi.Input.mapInputValue<
            List<GetClusterNotificationConfigPubsub>,
            List<Map<String, dynamic>>
          >(
            pubsubs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNotificationConfigPubsub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubs: pulumi.decodeInput(
        map['pubsubs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNotificationConfigPubsub.fromMap,
        ),
      ),
    );
  }
}
