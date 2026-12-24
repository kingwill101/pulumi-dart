// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Routing rule of an application gateway.
class const ApplicationGatewayRoutingRuleResponse({
  /// Backend address pool resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? backendAddressPool,

  /// Backend settings resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? backendSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Listener resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? listener,

  /// Name of the routing rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Priority of the routing rule.
  required final pulumi.Input<int> priority,

  /// The provisioning state of the request routing rule resource.
  required final pulumi.Input<String> provisioningState,

  /// Rule type.
  final pulumi.Input<String?>? ruleType,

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
      'backendSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(backendSettings, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'listener':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(listener, (value) => value.toMap()),
      'name': ?name,
      'priority': priority,
      'provisioningState': provisioningState,
      'ruleType': ?ruleType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResourceResponse.fromMap,
      ),
      backendSettings: pulumi.decodeOptionalObjectInput(
        map['backendSettings'],
        SubResourceResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      listener: pulumi.decodeOptionalObjectInput(
        map['listener'],
        SubResourceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeOptionalInput(
        map['ruleType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
