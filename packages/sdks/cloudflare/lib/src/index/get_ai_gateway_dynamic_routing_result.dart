// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_dynamic_routing_deployment.dart';
import 'get_ai_gateway_dynamic_routing_element.dart';
import 'get_ai_gateway_dynamic_routing_version.dart';

/// Result data returned by getAiGatewayDynamicRouting.
class const GetAiGatewayDynamicRoutingResult({
  final String? accountId,
  final String? createdAt,
  final GetAiGatewayDynamicRoutingDeployment? deployment,
  final List<GetAiGatewayDynamicRoutingElement>? elements,
  final String? gatewayId,

  /// The ID of this resource.
  final String? id,
  final String? modifiedAt,
  final String? name,
  final GetAiGatewayDynamicRoutingVersion? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'deployment': ?deployment?.toMap(),
      'elements': ?switch (elements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiGatewayDynamicRoutingElement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gatewayId': ?gatewayId,
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'version': ?version?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deployment: pulumi.decodeNullableObject(
        map['deployment'],
        GetAiGatewayDynamicRoutingDeployment.fromMap,
      ),
      elements: pulumi.decodeOptional(
        map['elements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiGatewayDynamicRoutingElement.fromMap,
        ),
      ),
      gatewayId: pulumi.decodeOptional(map['gatewayId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      version: pulumi.decodeNullableObject(
        map['version'],
        GetAiGatewayDynamicRoutingVersion.fromMap,
      ),
    );
  }
}
