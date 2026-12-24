// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'waiting_room_rules_rule.dart';

/// Input properties used for looking up and filtering WaitingRoomRules resources.
class const WaitingRoomRulesState({
  final pulumi.Input<List<WaitingRoomRulesRule>?>? rules,
  final pulumi.Input<String?>? waitingRoomId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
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
      'waitingRoomId': ?waitingRoomId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, WaitingRoomRulesRule.fromMap),
      ),
      waitingRoomId: pulumi.decodeOptionalInput(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
