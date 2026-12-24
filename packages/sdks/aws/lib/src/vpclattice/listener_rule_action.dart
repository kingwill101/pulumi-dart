// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action_fixed_response.dart';
import 'listener_rule_action_forward.dart';

class const ListenerRuleAction({
  /// Rule action that returns a custom HTTP response. See `fixedResponse` Block for details.
  final pulumi.Input<ListenerRuleActionFixedResponse?>? fixedResponse,

  /// Forward action. Traffic that matches the rule is forwarded to the specified target groups. See `forward` Block for details.
  final pulumi.Input<ListenerRuleActionForward?>? forward,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedResponse':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionFixedResponse,
            Map<String, dynamic>
          >(fixedResponse, (value) => value.toMap()),
      'forward':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionForward,
            Map<String, dynamic>
          >(forward, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedResponse: pulumi.decodeOptionalObjectInput(
        map['fixedResponse'],
        ListenerRuleActionFixedResponse.fromMap,
      ),
      forward: pulumi.decodeOptionalObjectInput(
        map['forward'],
        ListenerRuleActionForward.fromMap,
      ),
    );
  }
}
