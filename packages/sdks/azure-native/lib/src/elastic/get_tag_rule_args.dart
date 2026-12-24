// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elastic_get_tag_rule_args_doc}
/// Arguments for getTagRule.
/// {@endtemplate}
/// {@macro pulumi_elastic_get_tag_rule_args_doc}
class const GetTagRuleArgs({
  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Tag Rule Set resource name
  required final pulumi.Input<String> ruleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorName': monitorName,
      'resourceGroupName': resourceGroupName,
      'ruleSetName': ruleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleSetName: pulumi.decodeInput(map['ruleSetName'], pulumi.decodeString),
    );
  }
}
