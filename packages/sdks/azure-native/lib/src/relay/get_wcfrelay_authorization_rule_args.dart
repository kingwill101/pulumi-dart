// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_relay_get_wcfrelay_authorization_rule_args_doc}
/// Arguments for getWCFRelayAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_relay_get_wcfrelay_authorization_rule_args_doc}
class const GetWCFRelayAuthorizationRuleArgs({
  /// The authorization rule name.
  required final pulumi.Input<String> authorizationRuleName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The relay name.
  required final pulumi.Input<String> relayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': authorizationRuleName,
      'namespaceName': namespaceName,
      'relayName': relayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRuleName: pulumi.decodeInput(
        map['authorizationRuleName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      relayName: pulumi.decodeInput(map['relayName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
