// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_grid_and_resource_graph.dart';

/// Specifies additional publishing targets for scheduled events.
class const ScheduledEventsAdditionalPublishingTargets({
  /// The configuration parameters used while creating eventGridAndResourceGraph Scheduled Event setting.
  final pulumi.Input<EventGridAndResourceGraph?>? eventGridAndResourceGraph,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventGridAndResourceGraph':
          ?pulumi.Input.mapOptionalInputValue<
            EventGridAndResourceGraph,
            Map<String, dynamic>
          >(eventGridAndResourceGraph, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventGridAndResourceGraph: pulumi.decodeOptionalObjectInput(
        map['eventGridAndResourceGraph'],
        EventGridAndResourceGraph.fromMap,
      ),
    );
  }
}
