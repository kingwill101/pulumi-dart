// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_security_perimeter_access_rule_args_doc}
/// Arguments for getNetworkSecurityPerimeterAccessRule.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_security_perimeter_access_rule_args_doc}
class const GetNetworkSecurityPerimeterAccessRuleArgs({
  /// The name of the NSP access rule.
  required final pulumi.Input<String> accessRuleName,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// The name of the NSP profile.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRuleName': accessRuleName,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRuleName: pulumi.decodeInput(
        map['accessRuleName'],
        pulumi.decodeString,
      ),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
