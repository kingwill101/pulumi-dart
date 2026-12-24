// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_response_container_v1beta1.dart';

/// Pub/Sub specific notification config.
class const PubSubResponseContainerV1beta1({
  /// Enable notifications for Pub/Sub.
  required final pulumi.Input<bool> enabled,

  /// Allows filtering to one or more specific event types. If no filter is specified, or if a filter is specified with no event types, all event types will be sent
  required final pulumi.Input<FilterResponseContainerV1beta1> filter,

  /// The desired Pub/Sub topic to which notifications will be sent by GKE. Format is `projects/{project}/topics/{topic}`.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'filter':
          pulumi.Input.mapInputValue<
            FilterResponseContainerV1beta1,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        FilterResponseContainerV1beta1.fromMap,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
