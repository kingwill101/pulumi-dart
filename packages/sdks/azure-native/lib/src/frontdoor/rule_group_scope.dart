// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_scope.dart';

/// Defines the scope of the rule group.
class const RuleGroupScope({
  /// Defines the rule group name.
  required final pulumi.Input<String> ruleGroupName,

  /// List of rule scopes.
  final pulumi.Input<List<RuleScope>?>? ruleScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroupName': ruleGroupName,
      'ruleScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleScope>,
            List<Map<String, dynamic>>
          >(
            ruleScopes,
            (value) => pulumi.Input.encodeList<RuleScope, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      ruleScopes: pulumi.decodeOptionalInput(
        map['ruleScopes'],
        (value) => pulumi.decodeObjectList(value, RuleScope.fromMap),
      ),
    );
  }
}
