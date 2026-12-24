// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_event_buses_event_bus.dart';

/// Result data returned by getEventBuses.
class const GetEventBusesResult({
  /// This list of event buses.
  final List<GetEventBusesEventBus>? eventBuses,
  final String? namePrefix,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventBuses': ?switch (eventBuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEventBusesEventBus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'namePrefix': ?namePrefix,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventBuses: pulumi.decodeOptional(
        map['eventBuses'],
        (value) =>
            pulumi.decodeObjectList(value, GetEventBusesEventBus.fromMap),
      ),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
