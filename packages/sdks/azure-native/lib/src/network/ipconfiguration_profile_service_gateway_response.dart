// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_service_gateway_response.dart';

/// IP configuration profile child resource.
class const IPConfigurationProfileServiceGatewayResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the IP configuration profile resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the subnet resource to create a container network interface ip configuration.
  final pulumi.Input<SubnetServiceGatewayResponse?>? subnet,

  /// Sub Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetServiceGatewayResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetServiceGatewayResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
