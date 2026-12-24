// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_notification_config_pubsub_filter.dart';

class const ClusterNotificationConfigPubsub({
  /// Whether or not the notification config is enabled
  required final pulumi.Input<bool> enabled,

  /// Choose what type of notifications you want to receive. If no filters are applied, you'll receive all notification types. Structure is documented below.
  final pulumi.Input<ClusterNotificationConfigPubsubFilter?>? filter,

  /// The pubsub topic to push upgrade notifications to. Must be in the same project as the cluster. Must be in the format: `projects/{project}/topics/{topic}`.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNotificationConfigPubsubFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ClusterNotificationConfigPubsubFilter.fromMap,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
