// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetResponseInspectionHeader({
  required final pulumi.Input<List<String>> failureValues,

  /// Name of the rule. Must be unique within the Web ACL.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> successValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureValues': failureValues,
      'name': name,
      'successValues': successValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureValues: pulumi.decodeInput(
        map['failureValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      successValues: pulumi.decodeInput(
        map['successValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
