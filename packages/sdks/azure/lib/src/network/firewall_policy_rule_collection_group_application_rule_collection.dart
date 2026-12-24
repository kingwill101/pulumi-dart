// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_collection_group_application_rule_collection_rule.dart';

class const FirewallPolicyRuleCollectionGroupApplicationRuleCollection({
  /// The action to take for the application rules in this collection. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> action,

  /// The name which should be used for this application rule collection.
  required final pulumi.Input<String> name,

  /// The priority of the application rule collection. The range is `100` - `65000`.
  required final pulumi.Input<int> priority,

  /// One or more `applicationRule` blocks as defined below.
  required final pulumi.Input<
    List<FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'name': name,
      'priority': priority,
      'rules':
          pulumi.Input.mapInputValue<
            List<
              FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule
            >,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule
              .fromMap,
        ),
      ),
    );
  }
}
