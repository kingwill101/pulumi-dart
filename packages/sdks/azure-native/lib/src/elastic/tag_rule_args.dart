// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_tag_rules_properties.dart';

/// {@template pulumi_elastic_tag_rule_args_doc}
/// The set of arguments for TagRule.
/// {@endtemplate}
/// {@macro pulumi_elastic_tag_rule_args_doc}
class const TagRuleArgs({
  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// Properties of the monitoring tag rules.
  final pulumi.Input<MonitoringTagRulesProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Tag Rule Set resource name
  final pulumi.Input<String?>? ruleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorName': monitorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringTagRulesProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'ruleSetName': ?ruleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MonitoringTagRulesProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleSetName: pulumi.decodeOptionalInput(
        map['ruleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
