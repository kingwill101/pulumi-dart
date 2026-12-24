// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_rule_args_doc}
/// Arguments for getRule.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_rule_args_doc}
class const GetRuleArgs({
  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the delivery rule which is unique within the endpoint.
  required final pulumi.Input<String> ruleName,

  /// Name of the rule set under the profile which is unique globally.
  required final pulumi.Input<String> ruleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'ruleName': ruleName,
      'ruleSetName': ruleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      ruleSetName: pulumi.decodeInput(map['ruleSetName'], pulumi.decodeString),
    );
  }
}
