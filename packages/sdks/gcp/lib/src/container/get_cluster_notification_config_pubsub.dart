// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_notification_config_pubsub_filter.dart';

class const GetClusterNotificationConfigPubsub({
  /// Whether or not the notification config is enabled
  required final pulumi.Input<bool> enabled,

  /// Allows filtering to one or more specific event types. If event types are present, those and only those event types will be transmitted to the cluster. Other types will be skipped. If no filter is specified, or no event types are present, all event types will be sent
  required final pulumi.Input<List<GetClusterNotificationConfigPubsubFilter>>
  filters,

  /// The pubsub topic to push upgrade notifications to. Must be in the same project as the cluster. Must be in the format: projects/{project}/topics/{topic}.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'filters':
          pulumi.Input.mapInputValue<
            List<GetClusterNotificationConfigPubsubFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNotificationConfigPubsubFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNotificationConfigPubsubFilter.fromMap,
        ),
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
