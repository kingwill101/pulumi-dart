// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_url_path_map_path_rule.dart';

class const GetApplicationGatewayUrlPathMap({
  /// The ID of the Default Backend Address Pool.
  required final pulumi.Input<String> defaultBackendAddressPoolId,

  /// The Name of the Default Backend Address Pool which is used for this URL Path Map.
  required final pulumi.Input<String> defaultBackendAddressPoolName,

  /// The ID of the Default Backend HTTP Settings Collection.
  required final pulumi.Input<String> defaultBackendHttpSettingsId,

  /// The Name of the Default Backend HTTP Settings Collection which is used for this URL Path Map.
  required final pulumi.Input<String> defaultBackendHttpSettingsName,

  /// The ID of the Default Redirect Configuration.
  required final pulumi.Input<String> defaultRedirectConfigurationId,

  /// The Name of the Default Redirect Configuration which is used for this URL Path Map.
  required final pulumi.Input<String> defaultRedirectConfigurationName,
  required final pulumi.Input<String> defaultRewriteRuleSetId,

  /// The Name of the Default Rewrite Rule Set which is used for this URL Path Map.
  required final pulumi.Input<String> defaultRewriteRuleSetName,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// One or more `pathRule` blocks as defined above.
  required final pulumi.Input<List<GetApplicationGatewayUrlPathMapPathRule>>
  pathRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBackendAddressPoolId': defaultBackendAddressPoolId,
      'defaultBackendAddressPoolName': defaultBackendAddressPoolName,
      'defaultBackendHttpSettingsId': defaultBackendHttpSettingsId,
      'defaultBackendHttpSettingsName': defaultBackendHttpSettingsName,
      'defaultRedirectConfigurationId': defaultRedirectConfigurationId,
      'defaultRedirectConfigurationName': defaultRedirectConfigurationName,
      'defaultRewriteRuleSetId': defaultRewriteRuleSetId,
      'defaultRewriteRuleSetName': defaultRewriteRuleSetName,
      'id': id,
      'name': name,
      'pathRules':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayUrlPathMapPathRule>,
            List<Map<String, dynamic>>
          >(
            pathRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayUrlPathMapPathRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBackendAddressPoolId: pulumi.decodeInput(
        map['defaultBackendAddressPoolId'],
        pulumi.decodeString,
      ),
      defaultBackendAddressPoolName: pulumi.decodeInput(
        map['defaultBackendAddressPoolName'],
        pulumi.decodeString,
      ),
      defaultBackendHttpSettingsId: pulumi.decodeInput(
        map['defaultBackendHttpSettingsId'],
        pulumi.decodeString,
      ),
      defaultBackendHttpSettingsName: pulumi.decodeInput(
        map['defaultBackendHttpSettingsName'],
        pulumi.decodeString,
      ),
      defaultRedirectConfigurationId: pulumi.decodeInput(
        map['defaultRedirectConfigurationId'],
        pulumi.decodeString,
      ),
      defaultRedirectConfigurationName: pulumi.decodeInput(
        map['defaultRedirectConfigurationName'],
        pulumi.decodeString,
      ),
      defaultRewriteRuleSetId: pulumi.decodeInput(
        map['defaultRewriteRuleSetId'],
        pulumi.decodeString,
      ),
      defaultRewriteRuleSetName: pulumi.decodeInput(
        map['defaultRewriteRuleSetName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pathRules: pulumi.decodeInput(
        map['pathRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayUrlPathMapPathRule.fromMap,
        ),
      ),
    );
  }
}
