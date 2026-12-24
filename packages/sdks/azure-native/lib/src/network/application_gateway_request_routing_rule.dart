// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Request routing rule of an application gateway.
class const ApplicationGatewayRequestRoutingRule({
  /// Backend address pool resource of the application gateway.
  final pulumi.Input<SubResource?>? backendAddressPool,

  /// Backend http settings resource of the application gateway.
  final pulumi.Input<SubResource?>? backendHttpSettings,

  /// Http listener resource of the application gateway.
  final pulumi.Input<SubResource?>? httpListener,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load Distribution Policy resource of the application gateway.
  final pulumi.Input<SubResource?>? loadDistributionPolicy,

  /// Name of the request routing rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Priority of the request routing rule.
  final pulumi.Input<int?>? priority,

  /// Redirect configuration resource of the application gateway.
  final pulumi.Input<SubResource?>? redirectConfiguration,

  /// Rewrite Rule Set resource in Basic rule of the application gateway.
  final pulumi.Input<SubResource?>? rewriteRuleSet,

  /// Rule type.
  final pulumi.Input<dynamic>? ruleType,

  /// URL path map resource of the application gateway.
  final pulumi.Input<SubResource?>? urlPathMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'backendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendHttpSettings, (value) => value.toMap()),
      'httpListener':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(httpListener, (value) => value.toMap()),
      'id': ?id,
      'loadDistributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(loadDistributionPolicy, (value) => value.toMap()),
      'name': ?name,
      'priority': ?priority,
      'redirectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(redirectConfiguration, (value) => value.toMap()),
      'rewriteRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(rewriteRuleSet, (value) => value.toMap()),
      'ruleType': ?ruleType,
      'urlPathMap':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(urlPathMap, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResource.fromMap,
      ),
      backendHttpSettings: pulumi.decodeOptionalObjectInput(
        map['backendHttpSettings'],
        SubResource.fromMap,
      ),
      httpListener: pulumi.decodeOptionalObjectInput(
        map['httpListener'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadDistributionPolicy: pulumi.decodeOptionalObjectInput(
        map['loadDistributionPolicy'],
        SubResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      redirectConfiguration: pulumi.decodeOptionalObjectInput(
        map['redirectConfiguration'],
        SubResource.fromMap,
      ),
      rewriteRuleSet: pulumi.decodeOptionalObjectInput(
        map['rewriteRuleSet'],
        SubResource.fromMap,
      ),
      ruleType: pulumi.decodeOptionalInput(map['ruleType'], (value) => value),
      urlPathMap: pulumi.decodeOptionalObjectInput(
        map['urlPathMap'],
        SubResource.fromMap,
      ),
    );
  }
}
