// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Routing rule of an application gateway.
class const ApplicationGatewayRoutingRule({
  /// Backend address pool resource of the application gateway.
  final pulumi.Input<SubResource?>? backendAddressPool,

  /// Backend settings resource of the application gateway.
  final pulumi.Input<SubResource?>? backendSettings,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Listener resource of the application gateway.
  final pulumi.Input<SubResource?>? listener,

  /// Name of the routing rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Priority of the routing rule.
  required final pulumi.Input<int> priority,

  /// Rule type.
  final pulumi.Input<dynamic>? ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'backendSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendSettings, (value) => value.toMap()),
      'id': ?id,
      'listener':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(listener, (value) => value.toMap()),
      'name': ?name,
      'priority': priority,
      'ruleType': ?ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResource.fromMap,
      ),
      backendSettings: pulumi.decodeOptionalObjectInput(
        map['backendSettings'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      listener: pulumi.decodeOptionalObjectInput(
        map['listener'],
        SubResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      ruleType: pulumi.decodeOptionalInput(map['ruleType'], (value) => value),
    );
  }
}
