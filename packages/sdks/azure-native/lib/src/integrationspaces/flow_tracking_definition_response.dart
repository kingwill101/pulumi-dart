// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tracking_correlation_context_response.dart';
import 'tracking_event_definition_response.dart';

/// The workflow tracking definition.
class const FlowTrackingDefinitionResponse({
  /// The tracking correlation context.
  final pulumi.Input<TrackingCorrelationContextResponse?>? correlationContext,

  /// The tracking events.
  final pulumi.Input<Map<String, TrackingEventDefinitionResponse>?>? events,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationContext':
          ?pulumi.Input.mapOptionalInputValue<
            TrackingCorrelationContextResponse,
            Map<String, dynamic>
          >(correlationContext, (value) => value.toMap()),
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TrackingEventDefinitionResponse>,
            Map<String, Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TrackingEventDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correlationContext: pulumi.decodeOptionalObjectInput(
        map['correlationContext'],
        TrackingCorrelationContextResponse.fromMap,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectMap(
          value,
          TrackingEventDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
