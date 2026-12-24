// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayRequestRoutingRule({
  /// The ID of the associated Backend Address Pool.
  final pulumi.Input<String?>? backendAddressPoolId,

  /// The Name of the Backend Address Pool which should be used for this Routing Rule. Cannot be set if `redirectConfigurationName` is set.
  final pulumi.Input<String?>? backendAddressPoolName,

  /// The ID of the associated Backend HTTP Settings Configuration.
  final pulumi.Input<String?>? backendHttpSettingsId,

  /// The Name of the Backend HTTP Settings Collection which should be used for this Routing Rule. Cannot be set if `redirectConfigurationName` is set.
  final pulumi.Input<String?>? backendHttpSettingsName,

  /// The ID of the associated HTTP Listener.
  final pulumi.Input<String?>? httpListenerId,

  /// The Name of the HTTP Listener which should be used for this Routing Rule.
  required final pulumi.Input<String> httpListenerName,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Name of this Request Routing Rule.
  required final pulumi.Input<String> name,

  /// Rule evaluation order can be dictated by specifying an integer value from `1` to `20000` with `1` being the highest priority and `20000` being the lowest priority.
  ///
  /// &gt; **Note:** `priority` is required when `sku[0].tier` is set to `*_v2`.
  final pulumi.Input<int?>? priority,

  /// The ID of the associated Redirect Configuration.
  final pulumi.Input<String?>? redirectConfigurationId,

  /// The Name of the Redirect Configuration which should be used for this Routing Rule. Cannot be set if either `backendAddressPoolName` or `backendHttpSettingsName` is set.
  final pulumi.Input<String?>? redirectConfigurationName,

  /// The ID of the associated Rewrite Rule Set.
  final pulumi.Input<String?>? rewriteRuleSetId,

  /// The Name of the Rewrite Rule Set which should be used for this Routing Rule. Only valid for v2 SKUs.
  ///
  /// &gt; **Note:** `backendAddressPoolName`, `backendHttpSettingsName`, `redirectConfigurationName`, and `rewriteRuleSetName` are applicable only when `ruleType` is `Basic`.
  final pulumi.Input<String?>? rewriteRuleSetName,

  /// The Type of Routing that should be used for this Rule. Possible values are `Basic` and `PathBasedRouting`.
  required final pulumi.Input<String> ruleType,

  /// The ID of the associated URL Path Map.
  final pulumi.Input<String?>? urlPathMapId,

  /// The Name of the URL Path Map which should be associated with this Routing Rule.
  final pulumi.Input<String?>? urlPathMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': ?backendAddressPoolId,
      'backendAddressPoolName': ?backendAddressPoolName,
      'backendHttpSettingsId': ?backendHttpSettingsId,
      'backendHttpSettingsName': ?backendHttpSettingsName,
      'httpListenerId': ?httpListenerId,
      'httpListenerName': httpListenerName,
      'id': ?id,
      'name': name,
      'priority': ?priority,
      'redirectConfigurationId': ?redirectConfigurationId,
      'redirectConfigurationName': ?redirectConfigurationName,
      'rewriteRuleSetId': ?rewriteRuleSetId,
      'rewriteRuleSetName': ?rewriteRuleSetName,
      'ruleType': ruleType,
      'urlPathMapId': ?urlPathMapId,
      'urlPathMapName': ?urlPathMapName,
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
      httpListenerId: pulumi.decodeOptionalInput(
        map['httpListenerId'],
        pulumi.decodeString,
      ),
      httpListenerName: pulumi.decodeInput(
        map['httpListenerName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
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
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      urlPathMapId: pulumi.decodeOptionalInput(
        map['urlPathMapId'],
        pulumi.decodeString,
      ),
      urlPathMapName: pulumi.decodeOptionalInput(
        map['urlPathMapName'],
        pulumi.decodeString,
      ),
    );
  }
}
