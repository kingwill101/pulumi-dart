// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Request routing rule of an application gateway.
class const ApplicationGatewayRequestRoutingRuleResponse({
  /// Backend address pool resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? backendAddressPool,

  /// Backend http settings resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? backendHttpSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Http listener resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? httpListener,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load Distribution Policy resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? loadDistributionPolicy,

  /// Name of the request routing rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Priority of the request routing rule.
  final pulumi.Input<int?>? priority,

  /// The provisioning state of the request routing rule resource.
  required final pulumi.Input<String> provisioningState,

  /// Redirect configuration resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? redirectConfiguration,

  /// Rewrite Rule Set resource in Basic rule of the application gateway.
  final pulumi.Input<SubResourceResponse?>? rewriteRuleSet,

  /// Rule type.
  final pulumi.Input<String?>? ruleType,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// URL path map resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? urlPathMap,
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
      'httpListener':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(httpListener, (value) => value.toMap()),
      'id': ?id,
      'loadDistributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(loadDistributionPolicy, (value) => value.toMap()),
      'name': ?name,
      'priority': ?priority,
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
      'ruleType': ?ruleType,
      'type': type,
      'urlPathMap':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(urlPathMap, (value) => value.toMap()),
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
      httpListener: pulumi.decodeOptionalObjectInput(
        map['httpListener'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadDistributionPolicy: pulumi.decodeOptionalObjectInput(
        map['loadDistributionPolicy'],
        SubResourceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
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
      ruleType: pulumi.decodeOptionalInput(
        map['ruleType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      urlPathMap: pulumi.decodeOptionalObjectInput(
        map['urlPathMap'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
