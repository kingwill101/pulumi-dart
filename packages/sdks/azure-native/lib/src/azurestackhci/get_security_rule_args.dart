// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_security_rule_args_doc}
/// Arguments for getSecurityRule.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_security_rule_args_doc}
class const GetSecurityRuleArgs({
  /// Name of the network security group
  required final pulumi.Input<String> networkSecurityGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the security rule.
  required final pulumi.Input<String> securityRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkSecurityGroupName': networkSecurityGroupName,
      'resourceGroupName': resourceGroupName,
      'securityRuleName': securityRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkSecurityGroupName: pulumi.decodeInput(
        map['networkSecurityGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityRuleName: pulumi.decodeInput(
        map['securityRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
