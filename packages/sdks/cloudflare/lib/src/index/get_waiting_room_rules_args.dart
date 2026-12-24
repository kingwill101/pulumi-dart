// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_waiting_room_rules_get_waiting_room_rules_args_doc}
/// Arguments for getWaitingRoomRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_waiting_room_rules_get_waiting_room_rules_args_doc}
class const GetWaitingRoomRulesArgs({
  required final pulumi.Input<String> waitingRoomId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'waitingRoomId': waitingRoomId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      waitingRoomId: pulumi.decodeInput(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
