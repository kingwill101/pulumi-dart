// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_path_rule_response.dart';
import 'sub_resource_response.dart';

/// UrlPathMaps give a url path to the backend mapping information for PathBasedRouting.
class const ApplicationGatewayUrlPathMapResponse({
  /// Default backend address pool resource of URL path map.
  final pulumi.Input<SubResourceResponse?>? defaultBackendAddressPool,

  /// Default backend http settings resource of URL path map.
  final pulumi.Input<SubResourceResponse?>? defaultBackendHttpSettings,

  /// Default Load Distribution Policy resource of URL path map.
  final pulumi.Input<SubResourceResponse?>? defaultLoadDistributionPolicy,

  /// Default redirect configuration resource of URL path map.
  final pulumi.Input<SubResourceResponse?>? defaultRedirectConfiguration,

  /// Default Rewrite rule set resource of URL path map.
  final pulumi.Input<SubResourceResponse?>? defaultRewriteRuleSet,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the URL path map that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path rule of URL path map resource.
  final pulumi.Input<List<ApplicationGatewayPathRuleResponse>?>? pathRules,

  /// The provisioning state of the URL path map resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBackendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(defaultBackendAddressPool, (value) => value.toMap()),
      'defaultBackendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(defaultBackendHttpSettings, (value) => value.toMap()),
      'defaultLoadDistributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(defaultLoadDistributionPolicy, (value) => value.toMap()),
      'defaultRedirectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(defaultRedirectConfiguration, (value) => value.toMap()),
      'defaultRewriteRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(defaultRewriteRuleSet, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'pathRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPathRuleResponse>,
            List<Map<String, dynamic>>
          >(
            pathRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPathRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBackendAddressPool: pulumi.decodeOptionalObjectInput(
        map['defaultBackendAddressPool'],
        SubResourceResponse.fromMap,
      ),
      defaultBackendHttpSettings: pulumi.decodeOptionalObjectInput(
        map['defaultBackendHttpSettings'],
        SubResourceResponse.fromMap,
      ),
      defaultLoadDistributionPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultLoadDistributionPolicy'],
        SubResourceResponse.fromMap,
      ),
      defaultRedirectConfiguration: pulumi.decodeOptionalObjectInput(
        map['defaultRedirectConfiguration'],
        SubResourceResponse.fromMap,
      ),
      defaultRewriteRuleSet: pulumi.decodeOptionalObjectInput(
        map['defaultRewriteRuleSet'],
        SubResourceResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pathRules: pulumi.decodeOptionalInput(
        map['pathRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPathRuleResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
