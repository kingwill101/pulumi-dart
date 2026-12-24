// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// IP configuration for virtual network gateway.
class const VirtualNetworkGatewayIPConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Private IP Address for this gateway.
  required final pulumi.Input<String> privateIPAddress,

  /// The private IP address allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// The provisioning state of the virtual network gateway IP configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the public IP resource.
  final pulumi.Input<SubResourceResponse?>? publicIPAddress,

  /// The reference to the subnet resource.
  final pulumi.Input<SubResourceResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'privateIPAddress': privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': provisioningState,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        SubResourceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
