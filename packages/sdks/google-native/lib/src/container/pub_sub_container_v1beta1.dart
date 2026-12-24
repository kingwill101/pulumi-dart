// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_container_v1beta1.dart';

/// Pub/Sub specific notification config.
class const PubSubContainerV1beta1({
  /// Enable notifications for Pub/Sub.
  final pulumi.Input<bool?>? enabled,

  /// Allows filtering to one or more specific event types. If no filter is specified, or if a filter is specified with no event types, all event types will be sent
  final pulumi.Input<FilterContainerV1beta1?>? filter,

  /// The desired Pub/Sub topic to which notifications will be sent by GKE. Format is `projects/{project}/topics/{topic}`.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            FilterContainerV1beta1,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        FilterContainerV1beta1.fromMap,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
