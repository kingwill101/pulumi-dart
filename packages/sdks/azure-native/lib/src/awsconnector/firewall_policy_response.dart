// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_action_response.dart';
import 'rule_variables_model_response.dart';
import 'stateful_engine_options_response.dart';
import 'stateful_rule_group_reference_response.dart';
import 'stateless_rule_group_reference_response.dart';

/// Definition of FirewallPolicy
class const FirewallPolicyResponse({
  /// Property policyVariables
  final pulumi.Input<RuleVariablesModelResponse?>? policyVariables,

  /// Property statefulDefaultActions
  final pulumi.Input<List<String>?>? statefulDefaultActions,

  /// Property statefulEngineOptions
  final pulumi.Input<StatefulEngineOptionsResponse?>? statefulEngineOptions,

  /// Property statefulRuleGroupReferences
  final pulumi.Input<List<StatefulRuleGroupReferenceResponse>?>?
  statefulRuleGroupReferences,

  /// Property statelessCustomActions
  final pulumi.Input<List<CustomActionResponse>?>? statelessCustomActions,

  /// Property statelessDefaultActions
  final pulumi.Input<List<String>?>? statelessDefaultActions,

  /// Property statelessFragmentDefaultActions
  final pulumi.Input<List<String>?>? statelessFragmentDefaultActions,

  /// Property statelessRuleGroupReferences
  final pulumi.Input<List<StatelessRuleGroupReferenceResponse>?>?
  statelessRuleGroupReferences,

  /// A resource ARN.
  final pulumi.Input<String?>? tlsInspectionConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyVariables':
          ?pulumi.Input.mapOptionalInputValue<
            RuleVariablesModelResponse,
            Map<String, dynamic>
          >(policyVariables, (value) => value.toMap()),
      'statefulDefaultActions': ?statefulDefaultActions,
      'statefulEngineOptions':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulEngineOptionsResponse,
            Map<String, dynamic>
          >(statefulEngineOptions, (value) => value.toMap()),
      'statefulRuleGroupReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatefulRuleGroupReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            statefulRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  StatefulRuleGroupReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessCustomActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomActionResponse>,
            List<Map<String, dynamic>>
          >(
            statelessCustomActions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessDefaultActions': ?statelessDefaultActions,
      'statelessFragmentDefaultActions': ?statelessFragmentDefaultActions,
      'statelessRuleGroupReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatelessRuleGroupReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            statelessRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  StatelessRuleGroupReferenceResponse,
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
        RuleVariablesModelResponse.fromMap,
      ),
      statefulDefaultActions: pulumi.decodeOptionalInput(
        map['statefulDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statefulEngineOptions: pulumi.decodeOptionalObjectInput(
        map['statefulEngineOptions'],
        StatefulEngineOptionsResponse.fromMap,
      ),
      statefulRuleGroupReferences: pulumi.decodeOptionalInput(
        map['statefulRuleGroupReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          StatefulRuleGroupReferenceResponse.fromMap,
        ),
      ),
      statelessCustomActions: pulumi.decodeOptionalInput(
        map['statelessCustomActions'],
        (value) => pulumi.decodeObjectList(value, CustomActionResponse.fromMap),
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
        (value) => pulumi.decodeObjectList(
          value,
          StatelessRuleGroupReferenceResponse.fromMap,
        ),
      ),
      tlsInspectionConfigurationArn: pulumi.decodeOptionalInput(
        map['tlsInspectionConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
