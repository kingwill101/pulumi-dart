// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Path rule of URL path map of an application gateway.
class const ApplicationGatewayPathRule({
  /// Backend address pool resource of URL path map path rule.
  final pulumi.Input<SubResource?>? backendAddressPool,

  /// Backend http settings resource of URL path map path rule.
  final pulumi.Input<SubResource?>? backendHttpSettings,

  /// Reference to the FirewallPolicy resource.
  final pulumi.Input<SubResource?>? firewallPolicy,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load Distribution Policy resource of URL path map path rule.
  final pulumi.Input<SubResource?>? loadDistributionPolicy,

  /// Name of the path rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path rules of URL path map.
  final pulumi.Input<List<String>?>? paths,

  /// Redirect configuration resource of URL path map path rule.
  final pulumi.Input<SubResource?>? redirectConfiguration,

  /// Rewrite rule set resource of URL path map path rule.
  final pulumi.Input<SubResource?>? rewriteRuleSet,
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
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'id': ?id,
      'loadDistributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(loadDistributionPolicy, (value) => value.toMap()),
      'name': ?name,
      'paths': ?paths,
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
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadDistributionPolicy: pulumi.decodeOptionalObjectInput(
        map['loadDistributionPolicy'],
        SubResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redirectConfiguration: pulumi.decodeOptionalObjectInput(
        map['redirectConfiguration'],
        SubResource.fromMap,
      ),
      rewriteRuleSet: pulumi.decodeOptionalObjectInput(
        map['rewriteRuleSet'],
        SubResource.fromMap,
      ),
    );
  }
}
