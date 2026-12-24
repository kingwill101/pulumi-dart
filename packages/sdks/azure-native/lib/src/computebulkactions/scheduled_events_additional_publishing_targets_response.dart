// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_grid_and_resource_graph_response.dart';

/// Specifies additional publishing targets for scheduled events.
class const ScheduledEventsAdditionalPublishingTargetsResponse({
  /// The configuration parameters used while creating eventGridAndResourceGraph Scheduled Event setting.
  final pulumi.Input<EventGridAndResourceGraphResponse?>?
  eventGridAndResourceGraph,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventGridAndResourceGraph':
          ?pulumi.Input.mapOptionalInputValue<
            EventGridAndResourceGraphResponse,
            Map<String, dynamic>
          >(eventGridAndResourceGraph, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventGridAndResourceGraph: pulumi.decodeOptionalObjectInput(
        map['eventGridAndResourceGraph'],
        EventGridAndResourceGraphResponse.fromMap,
      ),
    );
  }
}
