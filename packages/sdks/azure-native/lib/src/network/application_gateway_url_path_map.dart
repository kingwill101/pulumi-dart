// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_path_rule.dart';
import 'sub_resource.dart';

/// UrlPathMaps give a url path to the backend mapping information for PathBasedRouting.
class const ApplicationGatewayUrlPathMap({
  /// Default backend address pool resource of URL path map.
  final pulumi.Input<SubResource?>? defaultBackendAddressPool,

  /// Default backend http settings resource of URL path map.
  final pulumi.Input<SubResource?>? defaultBackendHttpSettings,

  /// Default Load Distribution Policy resource of URL path map.
  final pulumi.Input<SubResource?>? defaultLoadDistributionPolicy,

  /// Default redirect configuration resource of URL path map.
  final pulumi.Input<SubResource?>? defaultRedirectConfiguration,

  /// Default Rewrite rule set resource of URL path map.
  final pulumi.Input<SubResource?>? defaultRewriteRuleSet,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the URL path map that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path rule of URL path map resource.
  final pulumi.Input<List<ApplicationGatewayPathRule>?>? pathRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBackendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(defaultBackendAddressPool, (value) => value.toMap()),
      'defaultBackendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(defaultBackendHttpSettings, (value) => value.toMap()),
      'defaultLoadDistributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(defaultLoadDistributionPolicy, (value) => value.toMap()),
      'defaultRedirectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(defaultRedirectConfiguration, (value) => value.toMap()),
      'defaultRewriteRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(defaultRewriteRuleSet, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'pathRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPathRule>,
            List<Map<String, dynamic>>
          >(
            pathRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPathRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBackendAddressPool: pulumi.decodeOptionalObjectInput(
        map['defaultBackendAddressPool'],
        SubResource.fromMap,
      ),
      defaultBackendHttpSettings: pulumi.decodeOptionalObjectInput(
        map['defaultBackendHttpSettings'],
        SubResource.fromMap,
      ),
      defaultLoadDistributionPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultLoadDistributionPolicy'],
        SubResource.fromMap,
      ),
      defaultRedirectConfiguration: pulumi.decodeOptionalObjectInput(
        map['defaultRedirectConfiguration'],
        SubResource.fromMap,
      ),
      defaultRewriteRuleSet: pulumi.decodeOptionalObjectInput(
        map['defaultRewriteRuleSet'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pathRules: pulumi.decodeOptionalInput(
        map['pathRules'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationGatewayPathRule.fromMap),
      ),
    );
  }
}
