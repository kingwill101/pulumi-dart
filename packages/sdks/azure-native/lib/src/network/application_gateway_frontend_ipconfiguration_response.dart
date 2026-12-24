// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Frontend IP configuration of an application gateway.
class const ApplicationGatewayFrontendIPConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the frontend IP configuration that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// PrivateIPAddress of the network interface IP Configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// The private IP address allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// Reference to the application gateway private link configuration.
  final pulumi.Input<SubResourceResponse?>? privateLinkConfiguration,

  /// The provisioning state of the frontend IP configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// Reference to the PublicIP resource.
  final pulumi.Input<SubResourceResponse?>? publicIPAddress,

  /// Reference to the subnet resource.
  final pulumi.Input<SubResourceResponse?>? subnet,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'privateLinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(privateLinkConfiguration, (value) => value.toMap()),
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
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      privateLinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateLinkConfiguration'],
        SubResourceResponse.fromMap,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
