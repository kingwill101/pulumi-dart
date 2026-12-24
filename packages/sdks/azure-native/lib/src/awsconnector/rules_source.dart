// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_source_list.dart';
import 'stateful_rule.dart';
import 'stateless_rules_and_custom_actions.dart';

/// Definition of RulesSource
class const RulesSource({
  /// Property rulesSourceList
  final pulumi.Input<RulesSourceList?>? rulesSourceList,

  /// Property rulesString
  final pulumi.Input<String?>? rulesString,

  /// Property statefulRules
  final pulumi.Input<List<StatefulRule>?>? statefulRules,

  /// Property statelessRulesAndCustomActions
  final pulumi.Input<StatelessRulesAndCustomActions?>?
  statelessRulesAndCustomActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rulesSourceList':
          ?pulumi.Input.mapOptionalInputValue<
            RulesSourceList,
            Map<String, dynamic>
          >(rulesSourceList, (value) => value.toMap()),
      'rulesString': ?rulesString,
      'statefulRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatefulRule>,
            List<Map<String, dynamic>>
          >(
            statefulRules,
            (value) =>
                pulumi.Input.encodeList<StatefulRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'statelessRulesAndCustomActions':
          ?pulumi.Input.mapOptionalInputValue<
            StatelessRulesAndCustomActions,
            Map<String, dynamic>
          >(statelessRulesAndCustomActions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rulesSourceList: pulumi.decodeOptionalObjectInput(
        map['rulesSourceList'],
        RulesSourceList.fromMap,
      ),
      rulesString: pulumi.decodeOptionalInput(
        map['rulesString'],
        pulumi.decodeString,
      ),
      statefulRules: pulumi.decodeOptionalInput(
        map['statefulRules'],
        (value) => pulumi.decodeObjectList(value, StatefulRule.fromMap),
      ),
      statelessRulesAndCustomActions: pulumi.decodeOptionalObjectInput(
        map['statelessRulesAndCustomActions'],
        StatelessRulesAndCustomActions.fromMap,
      ),
    );
  }
}
