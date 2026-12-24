// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'waiting_room_rules_rule.dart';

/// {@template pulumi_index_waiting_room_rules_waiting_room_rules_args_doc}
/// The set of arguments for WaitingRoomRules.
/// {@endtemplate}
/// {@macro pulumi_index_waiting_room_rules_waiting_room_rules_args_doc}
class const WaitingRoomRulesArgs({
  required final pulumi.Input<List<WaitingRoomRulesRule>> rules,
  required final pulumi.Input<String> waitingRoomId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<WaitingRoomRulesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  WaitingRoomRulesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitingRoomId': waitingRoomId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, WaitingRoomRulesRule.fromMap),
      ),
      waitingRoomId: pulumi.decodeInput(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
