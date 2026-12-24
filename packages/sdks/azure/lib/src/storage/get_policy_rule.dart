// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_rule_action.dart';
import 'get_policy_rule_filter.dart';

class const GetPolicyRule({
  /// An `actions` block as documented below.
  required final pulumi.Input<List<GetPolicyRuleAction>> actions,

  /// Boolean to specify whether the rule is enabled.
  required final pulumi.Input<bool> enabled,

  /// A `filter` block as documented below.
  required final pulumi.Input<List<GetPolicyRuleFilter>> filters,

  /// The filter tag name used for tag based filtering for blob objects.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetPolicyRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'filters':
          pulumi.Input.mapInputValue<
            List<GetPolicyRuleFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyRuleFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, GetPolicyRuleAction.fromMap),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetPolicyRuleFilter.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
