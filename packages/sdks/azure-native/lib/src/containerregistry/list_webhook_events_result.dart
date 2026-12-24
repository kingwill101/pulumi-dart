// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_response.dart';

/// Result data returned by listWebhookEvents.
class const ListWebhookEventsResult({
  /// The URI that can be used to request the next list of events.
  final String? nextLink,

  /// The list of events. Since this list may be incomplete, the nextLink field should be used to request the next list of events.
  final List<EventResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EventResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, EventResponse.fromMap),
      ),
    );
  }
}
