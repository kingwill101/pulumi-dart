// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_waiting_room_events_get_waiting_room_events_args_doc}
/// Arguments for getWaitingRoomEvents.
/// {@endtemplate}
/// {@macro pulumi_index_get_waiting_room_events_get_waiting_room_events_args_doc}
class const GetWaitingRoomEventsArgs({
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
  required final pulumi.Input<String> waitingRoomId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxItems': ?maxItems,
      'waitingRoomId': waitingRoomId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      waitingRoomId: pulumi.decodeInput(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
