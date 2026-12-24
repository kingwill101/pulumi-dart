// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_url_path_map_path_rule.dart';

class const ApplicationGatewayUrlPathMap({
  /// The ID of the Default Backend Address Pool.
  final pulumi.Input<String?>? defaultBackendAddressPoolId,

  /// The Name of the Default Backend Address Pool which should be used for this URL Path Map. Cannot be set if `defaultRedirectConfigurationName` is set.
  final pulumi.Input<String?>? defaultBackendAddressPoolName,

  /// The ID of the Default Backend HTTP Settings Collection.
  final pulumi.Input<String?>? defaultBackendHttpSettingsId,

  /// The Name of the Default Backend HTTP Settings Collection which should be used for this URL Path Map. Cannot be set if `defaultRedirectConfigurationName` is set.
  final pulumi.Input<String?>? defaultBackendHttpSettingsName,

  /// The ID of the Default Redirect Configuration.
  final pulumi.Input<String?>? defaultRedirectConfigurationId,

  /// The Name of the Default Redirect Configuration which should be used for this URL Path Map. Cannot be set if either `defaultBackendAddressPoolName` or `defaultBackendHttpSettingsName` is set.
  ///
  /// &gt; **Note:** Both `defaultBackendAddressPoolName` and `defaultBackendHttpSettingsName` or `defaultRedirectConfigurationName` should be specified.
  final pulumi.Input<String?>? defaultRedirectConfigurationName,
  final pulumi.Input<String?>? defaultRewriteRuleSetId,

  /// The Name of the Default Rewrite Rule Set which should be used for this URL Path Map. Only valid for v2 SKUs.
  final pulumi.Input<String?>? defaultRewriteRuleSetName,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Name of the URL Path Map.
  required final pulumi.Input<String> name,

  /// One or more `pathRule` blocks as defined above.
  required final pulumi.Input<List<ApplicationGatewayUrlPathMapPathRule>>
  pathRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBackendAddressPoolId': ?defaultBackendAddressPoolId,
      'defaultBackendAddressPoolName': ?defaultBackendAddressPoolName,
      'defaultBackendHttpSettingsId': ?defaultBackendHttpSettingsId,
      'defaultBackendHttpSettingsName': ?defaultBackendHttpSettingsName,
      'defaultRedirectConfigurationId': ?defaultRedirectConfigurationId,
      'defaultRedirectConfigurationName': ?defaultRedirectConfigurationName,
      'defaultRewriteRuleSetId': ?defaultRewriteRuleSetId,
      'defaultRewriteRuleSetName': ?defaultRewriteRuleSetName,
      'id': ?id,
      'name': name,
      'pathRules':
          pulumi.Input.mapInputValue<
            List<ApplicationGatewayUrlPathMapPathRule>,
            List<Map<String, dynamic>>
          >(
            pathRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayUrlPathMapPathRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBackendAddressPoolId: pulumi.decodeOptionalInput(
        map['defaultBackendAddressPoolId'],
        pulumi.decodeString,
      ),
      defaultBackendAddressPoolName: pulumi.decodeOptionalInput(
        map['defaultBackendAddressPoolName'],
        pulumi.decodeString,
      ),
      defaultBackendHttpSettingsId: pulumi.decodeOptionalInput(
        map['defaultBackendHttpSettingsId'],
        pulumi.decodeString,
      ),
      defaultBackendHttpSettingsName: pulumi.decodeOptionalInput(
        map['defaultBackendHttpSettingsName'],
        pulumi.decodeString,
      ),
      defaultRedirectConfigurationId: pulumi.decodeOptionalInput(
        map['defaultRedirectConfigurationId'],
        pulumi.decodeString,
      ),
      defaultRedirectConfigurationName: pulumi.decodeOptionalInput(
        map['defaultRedirectConfigurationName'],
        pulumi.decodeString,
      ),
      defaultRewriteRuleSetId: pulumi.decodeOptionalInput(
        map['defaultRewriteRuleSetId'],
        pulumi.decodeString,
      ),
      defaultRewriteRuleSetName: pulumi.decodeOptionalInput(
        map['defaultRewriteRuleSetName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pathRules: pulumi.decodeInput(
        map['pathRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayUrlPathMapPathRule.fromMap,
        ),
      ),
    );
  }
}
