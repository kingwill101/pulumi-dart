// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_waiting_room_event_get_waiting_room_event_args_doc}
/// Arguments for getWaitingRoomEvent.
/// {@endtemplate}
/// {@macro pulumi_index_get_waiting_room_event_get_waiting_room_event_args_doc}
class const GetWaitingRoomEventArgs({
  required final pulumi.Input<String> eventId,
  required final pulumi.Input<String> waitingRoomId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventId': eventId,
      'waitingRoomId': waitingRoomId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventId: pulumi.decodeInput(map['eventId'], pulumi.decodeString),
      waitingRoomId: pulumi.decodeInput(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
