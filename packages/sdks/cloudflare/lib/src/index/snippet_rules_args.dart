// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snippet_rules_rule.dart';

/// {@template pulumi_index_snippet_rules_snippet_rules_args_doc}
/// The set of arguments for SnippetRules.
/// {@endtemplate}
/// {@macro pulumi_index_snippet_rules_snippet_rules_args_doc}
class const SnippetRulesArgs({
  /// Lists snippet rules.
  required final pulumi.Input<List<SnippetRulesRule>> rules,

  /// Use this field to specify the unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<SnippetRulesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<SnippetRulesRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, SnippetRulesRule.fromMap),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
