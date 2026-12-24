// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inline_event_properties.dart';

/// The event type information for Channels.
class const EventTypeInfo({
  /// A collection of inline event types for the resource. The inline event type keys are of type string which represents the name of the event.
  /// An example of a valid inline event name is "Contoso.OrderCreated".
  /// The inline event type values are of type InlineEventProperties and will contain additional information for every inline event type.
  final pulumi.Input<Map<String, InlineEventProperties>?>? inlineEventTypes,

  /// The kind of event type used.
  final pulumi.Input<dynamic>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlineEventTypes':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, InlineEventProperties>,
            Map<String, Map<String, dynamic>>
          >(
            inlineEventTypes,
            (value) =>
                pulumi.Input.encodeMapValues<
                  InlineEventProperties,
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
        (value) => pulumi.decodeObjectMap(value, InlineEventProperties.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
    );
  }
}
