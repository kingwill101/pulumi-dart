// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayUrlPathMapPathRule({
  /// The ID of the associated Backend Address Pool.
  final pulumi.Input<String?>? backendAddressPoolId,

  /// The Name of the Backend Address Pool to use for this Path Rule. Cannot be set if `redirectConfigurationName` is set.
  final pulumi.Input<String?>? backendAddressPoolName,

  /// The ID of the associated Backend HTTP Settings Configuration.
  final pulumi.Input<String?>? backendHttpSettingsId,

  /// The Name of the Backend HTTP Settings Collection to use for this Path Rule. Cannot be set if `redirectConfigurationName` is set.
  final pulumi.Input<String?>? backendHttpSettingsName,

  /// The ID of the Web Application Firewall Policy which should be used as an HTTP Listener.
  final pulumi.Input<String?>? firewallPolicyId,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Name of the Path Rule.
  required final pulumi.Input<String> name,

  /// A list of Paths used in this Path Rule.
  required final pulumi.Input<List<String>> paths,

  /// The ID of the associated Redirect Configuration.
  final pulumi.Input<String?>? redirectConfigurationId,

  /// The Name of a Redirect Configuration to use for this Path Rule. Cannot be set if `backendAddressPoolName` or `backendHttpSettingsName` is set.
  final pulumi.Input<String?>? redirectConfigurationName,

  /// The ID of the associated Rewrite Rule Set.
  final pulumi.Input<String?>? rewriteRuleSetId,

  /// The Name of the Rewrite Rule Set which should be used for this URL Path Map. Only valid for v2 SKUs.
  final pulumi.Input<String?>? rewriteRuleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': ?backendAddressPoolId,
      'backendAddressPoolName': ?backendAddressPoolName,
      'backendHttpSettingsId': ?backendHttpSettingsId,
      'backendHttpSettingsName': ?backendHttpSettingsName,
      'firewallPolicyId': ?firewallPolicyId,
      'id': ?id,
      'name': name,
      'paths': paths,
      'redirectConfigurationId': ?redirectConfigurationId,
      'redirectConfigurationName': ?redirectConfigurationName,
      'rewriteRuleSetId': ?rewriteRuleSetId,
      'rewriteRuleSetName': ?rewriteRuleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeOptionalInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      backendAddressPoolName: pulumi.decodeOptionalInput(
        map['backendAddressPoolName'],
        pulumi.decodeString,
      ),
      backendHttpSettingsId: pulumi.decodeOptionalInput(
        map['backendHttpSettingsId'],
        pulumi.decodeString,
      ),
      backendHttpSettingsName: pulumi.decodeOptionalInput(
        map['backendHttpSettingsName'],
        pulumi.decodeString,
      ),
      firewallPolicyId: pulumi.decodeOptionalInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redirectConfigurationId: pulumi.decodeOptionalInput(
        map['redirectConfigurationId'],
        pulumi.decodeString,
      ),
      redirectConfigurationName: pulumi.decodeOptionalInput(
        map['redirectConfigurationName'],
        pulumi.decodeString,
      ),
      rewriteRuleSetId: pulumi.decodeOptionalInput(
        map['rewriteRuleSetId'],
        pulumi.decodeString,
      ),
      rewriteRuleSetName: pulumi.decodeOptionalInput(
        map['rewriteRuleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
