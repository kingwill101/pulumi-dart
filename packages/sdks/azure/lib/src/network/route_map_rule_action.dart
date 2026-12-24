// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_map_rule_action_parameter.dart';

class const RouteMapRuleAction({
  /// A `parameter` block as defined below. Required if `type` is anything other than `Drop`.
  final pulumi.Input<List<RouteMapRuleActionParameter>?>? parameters,

  /// The type of the action to be taken. Possible values are `Add`, `Drop`, `Remove`, `Replace` and `Unknown`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteMapRuleActionParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RouteMapRuleActionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, RouteMapRuleActionParameter.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
