// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Path rule of URL path map of an application gateway.
class const ApplicationGatewayPathRuleResponse({
  /// Backend address pool resource of URL path map path rule.
  final pulumi.Input<SubResourceResponse?>? backendAddressPool,

  /// Backend http settings resource of URL path map path rule.
  final pulumi.Input<SubResourceResponse?>? backendHttpSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Reference to the FirewallPolicy resource.
  final pulumi.Input<SubResourceResponse?>? firewallPolicy,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load Distribution Policy resource of URL path map path rule.
  final pulumi.Input<SubResourceResponse?>? loadDistributionPolicy,

  /// Name of the path rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path rules of URL path map.
  final pulumi.Input<List<String>?>? paths,

  /// The provisioning state of the path rule resource.
  required final pulumi.Input<String> provisioningState,

  /// Redirect configuration resource of URL path map path rule.
  final pulumi.Input<SubResourceResponse?>? redirectConfiguration,

  /// Rewrite rule set resource of URL path map path rule.
  final pulumi.Input<SubResourceResponse?>? rewriteRuleSet,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'backendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(backendHttpSettings, (value) => value.toMap()),
      'etag': etag,
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'id': ?id,
      'loadDistributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(loadDistributionPolicy, (value) => value.toMap()),
      'name': ?name,
      'paths': ?paths,
      'provisioningState': provisioningState,
      'redirectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(redirectConfiguration, (value) => value.toMap()),
      'rewriteRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(rewriteRuleSet, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResourceResponse.fromMap,
      ),
      backendHttpSettings: pulumi.decodeOptionalObjectInput(
        map['backendHttpSettings'],
        SubResourceResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadDistributionPolicy: pulumi.decodeOptionalObjectInput(
        map['loadDistributionPolicy'],
        SubResourceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      redirectConfiguration: pulumi.decodeOptionalObjectInput(
        map['redirectConfiguration'],
        SubResourceResponse.fromMap,
      ),
      rewriteRuleSet: pulumi.decodeOptionalObjectInput(
        map['rewriteRuleSet'],
        SubResourceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
