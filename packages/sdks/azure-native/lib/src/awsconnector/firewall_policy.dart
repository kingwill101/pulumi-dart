// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_action.dart';
import 'rule_variables_model.dart';
import 'stateful_engine_options.dart';
import 'stateful_rule_group_reference.dart';
import 'stateless_rule_group_reference.dart';

/// Definition of FirewallPolicy
class const FirewallPolicy({
  /// Property policyVariables
  final pulumi.Input<RuleVariablesModel?>? policyVariables,

  /// Property statefulDefaultActions
  final pulumi.Input<List<String>?>? statefulDefaultActions,

  /// Property statefulEngineOptions
  final pulumi.Input<StatefulEngineOptions?>? statefulEngineOptions,

  /// Property statefulRuleGroupReferences
  final pulumi.Input<List<StatefulRuleGroupReference>?>?
  statefulRuleGroupReferences,

  /// Property statelessCustomActions
  final pulumi.Input<List<CustomAction>?>? statelessCustomActions,

  /// Property statelessDefaultActions
  final pulumi.Input<List<String>?>? statelessDefaultActions,

  /// Property statelessFragmentDefaultActions
  final pulumi.Input<List<String>?>? statelessFragmentDefaultActions,

  /// Property statelessRuleGroupReferences
  final pulumi.Input<List<StatelessRuleGroupReference>?>?
  statelessRuleGroupReferences,

  /// A resource ARN.
  final pulumi.Input<String?>? tlsInspectionConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyVariables':
          ?pulumi.Input.mapOptionalInputValue<
            RuleVariablesModel,
            Map<String, dynamic>
          >(policyVariables, (value) => value.toMap()),
      'statefulDefaultActions': ?statefulDefaultActions,
      'statefulEngineOptions':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulEngineOptions,
            Map<String, dynamic>
          >(statefulEngineOptions, (value) => value.toMap()),
      'statefulRuleGroupReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatefulRuleGroupReference>,
            List<Map<String, dynamic>>
          >(
            statefulRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  StatefulRuleGroupReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessCustomActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomAction>,
            List<Map<String, dynamic>>
          >(
            statelessCustomActions,
            (value) =>
                pulumi.Input.encodeList<CustomAction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'statelessDefaultActions': ?statelessDefaultActions,
      'statelessFragmentDefaultActions': ?statelessFragmentDefaultActions,
      'statelessRuleGroupReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatelessRuleGroupReference>,
            List<Map<String, dynamic>>
          >(
            statelessRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  StatelessRuleGroupReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsInspectionConfigurationArn': ?tlsInspectionConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyVariables: pulumi.decodeOptionalObjectInput(
        map['policyVariables'],
        RuleVariablesModel.fromMap,
      ),
      statefulDefaultActions: pulumi.decodeOptionalInput(
        map['statefulDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statefulEngineOptions: pulumi.decodeOptionalObjectInput(
        map['statefulEngineOptions'],
        StatefulEngineOptions.fromMap,
      ),
      statefulRuleGroupReferences: pulumi.decodeOptionalInput(
        map['statefulRuleGroupReferences'],
        (value) =>
            pulumi.decodeObjectList(value, StatefulRuleGroupReference.fromMap),
      ),
      statelessCustomActions: pulumi.decodeOptionalInput(
        map['statelessCustomActions'],
        (value) => pulumi.decodeObjectList(value, CustomAction.fromMap),
      ),
      statelessDefaultActions: pulumi.decodeOptionalInput(
        map['statelessDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statelessFragmentDefaultActions: pulumi.decodeOptionalInput(
        map['statelessFragmentDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statelessRuleGroupReferences: pulumi.decodeOptionalInput(
        map['statelessRuleGroupReferences'],
        (value) =>
            pulumi.decodeObjectList(value, StatelessRuleGroupReference.fromMap),
      ),
      tlsInspectionConfigurationArn: pulumi.decodeOptionalInput(
        map['tlsInspectionConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
