// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayRequestRoutingRule({
  /// The ID of the associated Backend Address Pool.
  required final pulumi.Input<String> backendAddressPoolId,

  /// The Name of the Backend Address Pool which is used for this Routing Rule.
  required final pulumi.Input<String> backendAddressPoolName,

  /// The ID of the associated Backend HTTP Settings Configuration.
  required final pulumi.Input<String> backendHttpSettingsId,

  /// The Name of the Backend HTTP Settings Collection which is used for this Routing Rule.
  required final pulumi.Input<String> backendHttpSettingsName,

  /// The ID of the associated HTTP Listener.
  required final pulumi.Input<String> httpListenerId,

  /// The Name of the HTTP Listener which is used for this Routing Rule.
  required final pulumi.Input<String> httpListenerName,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The Priority of this Routing Rule.
  required final pulumi.Input<int> priority,

  /// The ID of the associated Redirect Configuration.
  required final pulumi.Input<String> redirectConfigurationId,

  /// The Name of the Redirect Configuration which is used for this Routing Rule.
  required final pulumi.Input<String> redirectConfigurationName,

  /// The ID of the associated Rewrite Rule Set.
  required final pulumi.Input<String> rewriteRuleSetId,

  /// The Name of the Rewrite Rule Set which is used for this Routing Rule.
  required final pulumi.Input<String> rewriteRuleSetName,

  /// The Type of Routing that is used for this Rule.
  required final pulumi.Input<String> ruleType,

  /// The ID of the associated URL Path Map.
  required final pulumi.Input<String> urlPathMapId,

  /// The Name of the URL Path Map which is associated with this Routing Rule.
  required final pulumi.Input<String> urlPathMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': backendAddressPoolId,
      'backendAddressPoolName': backendAddressPoolName,
      'backendHttpSettingsId': backendHttpSettingsId,
      'backendHttpSettingsName': backendHttpSettingsName,
      'httpListenerId': httpListenerId,
      'httpListenerName': httpListenerName,
      'id': id,
      'name': name,
      'priority': priority,
      'redirectConfigurationId': redirectConfigurationId,
      'redirectConfigurationName': redirectConfigurationName,
      'rewriteRuleSetId': rewriteRuleSetId,
      'rewriteRuleSetName': rewriteRuleSetName,
      'ruleType': ruleType,
      'urlPathMapId': urlPathMapId,
      'urlPathMapName': urlPathMapName,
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
      httpListenerId: pulumi.decodeInput(
        map['httpListenerId'],
        pulumi.decodeString,
      ),
      httpListenerName: pulumi.decodeInput(
        map['httpListenerName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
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
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      urlPathMapId: pulumi.decodeInput(
        map['urlPathMapId'],
        pulumi.decodeString,
      ),
      urlPathMapName: pulumi.decodeInput(
        map['urlPathMapName'],
        pulumi.decodeString,
      ),
    );
  }
}
