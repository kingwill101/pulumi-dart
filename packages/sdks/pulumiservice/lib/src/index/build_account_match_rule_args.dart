// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_group_match_rule.dart';

/// {@template pulumi_index_build_account_match_rule_args_doc}
/// Arguments for buildAccountMatchRule.
/// {@endtemplate}
/// {@macro pulumi_index_build_account_match_rule_args_doc}
class const BuildAccountMatchRuleArgs({
  /// The rules. An entity matches if it matches any rule.
  required final pulumi.Input<List<PolicyGroupMatchRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<PolicyGroupMatchRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyGroupMatchRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, PolicyGroupMatchRule.fromMap),
      ),
    );
  }
}
