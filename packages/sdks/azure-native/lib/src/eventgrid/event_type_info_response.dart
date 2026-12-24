// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inline_event_properties_response.dart';

/// The event type information for Channels.
class const EventTypeInfoResponse({
  /// A collection of inline event types for the resource. The inline event type keys are of type string which represents the name of the event.
  /// An example of a valid inline event name is "Contoso.OrderCreated".
  /// The inline event type values are of type InlineEventProperties and will contain additional information for every inline event type.
  final pulumi.Input<Map<String, InlineEventPropertiesResponse>?>?
  inlineEventTypes,

  /// The kind of event type used.
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlineEventTypes':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, InlineEventPropertiesResponse>,
            Map<String, Map<String, dynamic>>
          >(
            inlineEventTypes,
            (value) =>
                pulumi.Input.encodeMapValues<
                  InlineEventPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlineEventTypes: pulumi.decodeOptionalInput(
        map['inlineEventTypes'],
        (value) => pulumi.decodeObjectMap(
          value,
          InlineEventPropertiesResponse.fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
