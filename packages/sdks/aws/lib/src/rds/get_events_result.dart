// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_events_event.dart';

/// Result data returned by getEvents.
class const GetEventsResult({
  final int? duration,
  final String? endTime,

  /// List of categories for the event.
  final List<String>? eventCategories,

  /// List of events. See `events` below.
  final List<GetEventsEvent>? events,
  final String? region,

  /// Identifier of the event source.
  final String? sourceIdentifier,

  /// Type of the event source.
  final String? sourceType,
  final String? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'endTime': ?endTime,
      'eventCategories': ?eventCategories,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEventsEvent, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'sourceIdentifier': ?sourceIdentifier,
      'sourceType': ?sourceType,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeInt),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      eventCategories: pulumi.decodeOptional(
        map['eventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeObjectList(value, GetEventsEvent.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sourceIdentifier: pulumi.decodeOptional(
        map['sourceIdentifier'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
    );
  }
}
