// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action.dart';

class const GetManagedRuleGroupRule({
  /// Action taken on a web request when it matches a rule's statement. See `action` Block for details.
  required final pulumi.Input<List<GetManagedRuleGroupRuleAction>> actions,

  /// Managed rule group name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleAction,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleAction.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
