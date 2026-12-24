// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayUrlPathMapPathRule({
  /// The ID of the associated Backend Address Pool.
  required final pulumi.Input<String> backendAddressPoolId,

  /// The Name of the Backend Address Pool which is used for this Routing Rule.
  required final pulumi.Input<String> backendAddressPoolName,

  /// The ID of the associated Backend HTTP Settings Configuration.
  required final pulumi.Input<String> backendHttpSettingsId,

  /// The Name of the Backend HTTP Settings Collection which is used for this Routing Rule.
  required final pulumi.Input<String> backendHttpSettingsName,

  /// The ID of the Web Application Firewall Policy which is used as an HTTP Listener for this Path Rule.
  required final pulumi.Input<String> firewallPolicyId,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// A list of Paths used in this Path Rule.
  required final pulumi.Input<List<String>> paths,

  /// The ID of the associated Redirect Configuration.
  required final pulumi.Input<String> redirectConfigurationId,

  /// The Name of the Redirect Configuration which is used for this Routing Rule.
  required final pulumi.Input<String> redirectConfigurationName,

  /// The ID of the associated Rewrite Rule Set.
  required final pulumi.Input<String> rewriteRuleSetId,

  /// The Name of the Rewrite Rule Set which is used for this Routing Rule.
  required final pulumi.Input<String> rewriteRuleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': backendAddressPoolId,
      'backendAddressPoolName': backendAddressPoolName,
      'backendHttpSettingsId': backendHttpSettingsId,
      'backendHttpSettingsName': backendHttpSettingsName,
      'firewallPolicyId': firewallPolicyId,
      'id': id,
      'name': name,
      'paths': paths,
      'redirectConfigurationId': redirectConfigurationId,
      'redirectConfigurationName': redirectConfigurationName,
      'rewriteRuleSetId': rewriteRuleSetId,
      'rewriteRuleSetName': rewriteRuleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      backendAddressPoolName: pulumi.decodeInput(
        map['backendAddressPoolName'],
        pulumi.decodeString,
      ),
      backendHttpSettingsId: pulumi.decodeInput(
        map['backendHttpSettingsId'],
        pulumi.decodeString,
      ),
      backendHttpSettingsName: pulumi.decodeInput(
        map['backendHttpSettingsName'],
        pulumi.decodeString,
      ),
      firewallPolicyId: pulumi.decodeInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redirectConfigurationId: pulumi.decodeInput(
        map['redirectConfigurationId'],
        pulumi.decodeString,
      ),
      redirectConfigurationName: pulumi.decodeInput(
        map['redirectConfigurationName'],
        pulumi.decodeString,
      ),
      rewriteRuleSetId: pulumi.decodeInput(
        map['rewriteRuleSetId'],
        pulumi.decodeString,
      ),
      rewriteRuleSetName: pulumi.decodeInput(
        map['rewriteRuleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
